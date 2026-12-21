"""Make the synthetic practice (clinic) and test (real estate) datasets. Fixed seeds, so re-runs give the same data.

Usage: python -m eval.make_data
"""
from __future__ import annotations

import random
from datetime import date, timedelta
from pathlib import Path

import pandas as pd

OUT = Path(__file__).parent / "data"
FIRST = ["Aarav", "Diya", "Rohan", "Ananya", "Kiran", "Meera", "Vikram", "Sneha", "Arjun", "Pooja", "Rahul", "Kavya",
         "Suresh", "Lakshmi", "Nikhil", "Divya", "Manoj", "Asha", "Harish", "Nisha", "Ravi", "Shreya", "Ajay", "Bhavna"]
LAST = ["Rao", "Sharma", "Gowda", "Iyer", "Reddy", "Nair", "Patil", "Hegde", "Shetty", "Kumar", "Menon", "Joshi"]


def name(r):
    return f"{r.choice(FIRST)} {r.choice(LAST)}"


def day(r, start: date, end: date) -> date:
    return start + timedelta(days=r.randrange((end - start).days + 1))


def inr(n: int) -> str:
    """Indian grouping: 8500000 -> '₹85,00,000'."""
    s = str(n)
    head, tail = s[:-3], s[-3:]
    parts = []
    while len(head) > 2:
        parts.insert(0, head[-2:])
        head = head[:-2]
    if head:
        parts.insert(0, head)
    return "₹" + ",".join(parts + [tail]) if parts else "₹" + tail


def clinic():
    r = random.Random(11)
    specs = ["Cardiology", "Dermatology", "General Medicine", "Orthopedics", "Pediatrics"]
    fee = {"Cardiology": 900, "Dermatology": 700, "General Medicine": 400, "Orthopedics": 800, "Pediatrics": 500}
    doctors = [{"doctor_id": i, "doctor_name": "Dr. " + name(r), "specialty": specs[(i - 1) % 5],
                "consultation_fee": fee[specs[(i - 1) % 5]] + r.choice([0, 100, 200]),
                "joined_on": day(r, date(2015, 1, 1), date(2025, 6, 30)).isoformat()} for i in range(1, 13)]
    patients = [{"patient_id": i, "patient_name": name(r), "gender": r.choice("MF"),
                 "birth_date": day(r, date(1950, 1, 1), date(2022, 12, 31)).isoformat(),
                 "city": r.choice(["Bangalore", "Mysuru", "Tumakuru", "Mandya", "Hassan"]),
                 "insurance": r.choice(["Star Health", "HDFC Ergo", "ICICI Lombard", None, None])}
                for i in range(1, 401)]
    appts, bills = [], []
    for i in range(1, 2201):
        d = doctors[r.randrange(12)]
        status = r.choices(["Completed", "No-show", "Cancelled"], [85, 8, 7])[0]
        when = day(r, date(2025, 1, 1), date(2026, 6, 30))
        appts.append({"appointment_id": i, "patient_id": r.randint(1, 380), "doctor_id": d["doctor_id"],
                      "appointment_date": when.isoformat(), "slot": r.choice(["Morning", "Afternoon", "Evening"]),
                      "status": status, "wait_minutes": r.randint(0, 90) if status == "Completed" and r.random() > .05 else None})
        if status == "Completed":
            amt = d["consultation_fee"] + r.choice([0, 0, 250, 600, 1500])
            bills.append({"bill_id": len(bills) + 1, "appointment_id": i, "amount": amt,
                          "paid_amount": amt if r.random() > .1 else r.choice([0, amt // 2]),
                          "payment_mode": r.choice(["UPI", "Cash", "Card", "Insurance"]), "bill_date": when.isoformat()})
    folder = OUT / "clinic"
    folder.mkdir(parents=True, exist_ok=True)
    for n, rows in [("doctors", doctors), ("patients", patients), ("appointments", appts), ("bills", bills)]:
        pd.DataFrame(rows).to_csv(folder / f"{n}.csv", index=False)


def realty():
    r = random.Random(29)
    areas = ["Whitefield", "HSR Layout", "Koramangala", "Electronic City", "Hebbal", "Sarjapur Road", "Yelahanka", "JP Nagar"]
    agents = []
    for i in range(1, 19):
        lead = None if i <= 4 else r.randint(1, 4)
        agents.append({"Agent ID": i, "Agent Name": name(r), "Team Lead ID": lead,
                       "Joined": day(r, date(2019, 1, 1), date(2025, 12, 31)).strftime("%d/%m/%Y"),
                       "Area": r.choice(areas)})
    props = []
    for i in range(1, 151):
        kind = r.choices(["Apartment", "Villa", "Plot"], [70, 15, 15])[0]
        bhk = None if kind == "Plot" else (r.choice([1, 2, 2, 3, 3]) if kind == "Apartment" else r.choice([3, 4, 4, 5]))
        sqft = (r.randint(5, 18) * 100 if kind == "Apartment" else r.randint(18, 45) * 100 if kind == "Villa"
                else r.randint(12, 40) * 100)
        rate = r.randint(55, 140) * 100
        props.append({"Property ID": f"PR{i:03d}", "Locality": r.choice(areas), "Type": kind, "BHK": bhk,
                      "Area (sqft)": sqft, "Asking Price": inr(sqft * rate // 10000 * 10000),
                      "Listed On": day(r, date(2024, 6, 1), date(2026, 5, 31)).strftime("%d/%m/%Y")})
    leads, visits, deals = [], [], []
    for i in range(1, 1201):
        created = day(r, date(2025, 1, 1), date(2026, 6, 30))
        status = r.choices(["New", "Contacted", "Site Visit", "Negotiation", "Won", "Lost"], [12, 25, 18, 8, 9, 28])[0]
        agent = r.randint(1, 18) if r.random() > .04 else None
        leads.append({"Lead ID": i, "Lead Name": name(r),
                      "Source": r.choice(["Facebook Ads", "Google Ads", "99acres", "Walk-in", "Referral"]),
                      "Budget (Lakh)": r.choice([40, 55, 70, 85, 100, 120, 150, 200, 300]),
                      "Created": created.strftime("%d/%m/%Y"), "Agent ID": agent, "Status": status})
        if status in ("Site Visit", "Negotiation", "Won", "Lost") and r.random() > .2:
            for _ in range(r.randint(1, 3)):
                visits.append({"Visit ID": len(visits) + 1, "Lead ID": i, "Property ID": f"PR{r.randint(1, 150):03d}",
                               "Visit Date": (created + timedelta(days=r.randint(2, 40))).strftime("%d/%m/%Y"),
                               "Rating": r.choice([1, 2, 3, 4, 5, None])})
        if status == "Won" and agent:
            p = props[r.randrange(150)]
            asking = int(p["Asking Price"].replace("₹", "").replace(",", ""))
            deals.append({"Deal ID": len(deals) + 1, "Lead ID": i, "Property ID": p["Property ID"], "Agent ID": agent,
                          "Deal Date": (created + timedelta(days=r.randint(20, 90))).strftime("%d/%m/%Y"),
                          "Final Price": inr(asking * r.randint(90, 100) // 100 // 1000 * 1000),
                          "Commission %": r.choice([1, 1.5, 2])})
    OUT.mkdir(exist_ok=True)
    with pd.ExcelWriter(OUT / "realty.xlsx") as w:
        for n, rows in [("Agents", agents), ("Properties", props), ("Leads", leads), ("Site Visits", visits), ("Deals", deals)]:
            pd.DataFrame(rows).to_excel(w, sheet_name=n, index=False)


if __name__ == "__main__":
    clinic()
    realty()
    print("written to", OUT)
