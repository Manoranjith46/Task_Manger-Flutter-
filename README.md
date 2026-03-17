# CaterConnect - Final Product Requirements Document (PRD)
## Version: 3.0 - Mano's Refined Model
## Lead Engineer: Manoranjith

---

## EXECUTIVE SUMMARY

CaterConnect is a **localized 3-sided marketplace** connecting:
- **Hirers** (event organizers) → Book workers & equipment in one platform
- **Workers** (college students) → Get paid gigs with commitment deposits
- **Vendors** (equipment suppliers) → Rent inventory with guaranteed payment

**Core Innovation**: 
- Workers commit via 10% deposit (solves no-show problem)
- Payment triggered at worker arrival (solves payment-but-no-show)
- Clear cancellation rules with fair compensation
- Both parties confirm attendance before payment processes

**Target Market**: Erode, Tamil Nadu (Tier-2 city)
**Launch Timeline**: 12 weeks MVP → Deployed to stores

---

## 1. BUSINESS MODEL

### Revenue Model: 1% Commission
- 1% from Worker earnings (hirer-side)
- 1% from Vendor rental revenue (hirer-side)
- No additional platform fees to end-users

### Pricing Structure

**Example Event:**
```
WORKERS:
- 5 servers × 4 hours × ₹300/hr = ₹6,000 gross
- 10% deposit per worker = ₹120 deposit (per worker)
- Total worker commitment: ₹600 (5 workers × ₹120)
- Platform commission (1%): ₹60
- Workers net pay: ₹6,000 - ₹60 = ₹5,940

VENDORS:
- 100 chairs @ ₹10/day = ₹1,000 gross
- Platform commission (1%): ₹10
- Vendor net pay: ₹1,000 - ₹10 = ₹990

HIRER PAYS:
- ₹6,000 (workers) + ₹1,000 (equipment) = ₹7,000
- Razorpay payment processing fee (2.99% + ₹0): ₹210
- TOTAL HIRER CHARGE: ₹7,210
```

---

## 2. ROLE-BASED FLOWS

### 2.1 HIRER FLOW (Event Organizer)

#### Step 1: Post Event Advertisement
```
Hirer opens app
  ↓
Click "Post New Event"
  ↓
Enter:
  - Event name: "Sharma Wedding Reception"
  - Date: April 20, 2024
  - Time: 2:00 PM - 6:00 PM (4 hours)
  - Location: Erode (with exact address)
  - Headcount: 100 people
  - Event type: Wedding/Corporate/College
  ↓
Systems calculates:
  - Event duration: 4 hours
  - Peak worker requirement: 4-6 servers
  - Peak equipment requirement: ~100 chairs, plates, etc.
  ↓
Ad posted, visible to workers immediately
  ↓
Hirer receives confirmation: "Ad posted successfully"
```

#### Step 2: Search & Request Workers
```
Hirer navigates to "Workers" section
  ↓
Filters/Search:
  - Skill: Serving / Bartending / Kitchen Prep
  - Experience: 1+ events completed
  - Rating: 4.0+ stars
  - Availability: April 20 (auto-filtered)
  - Hourly rate preference: ₹200-₹400
  ↓
View worker profiles:
  - Name, photo, rating, no-show rate
  - Skills, experience, reviews from previous hirers
  - Last 5 events
  ↓
Hirer selects 8 workers (over-request to account for rejections)
  ↓
For each worker, Hirer specifies:
  - Hours needed: 4 hours (2pm-6pm)
  - Hourly rate: ₹300/hr
  - Total: ₹1,200
  - 10% deposit required: ₹120
  - On-spot cash option: No
  ↓
Sends requests to all 8 workers
  ↓
Workers receive push notification:
  "New event! 4 servers needed April 20 2-6pm, ₹300/hr"
```

#### Step 3: Search & Request Equipment/Vendors
```
Hirer navigates to "Equipment" section
  ↓
Searches:
  - "Chairs, Tables, Plates, Glasses" etc.
  - For date: April 20
  - Quantity needed: 100 chairs, 100 plates, 100 glasses
  ↓
Views available vendors with inventory:
  - Vendor name, location, rating
  - Item: 100 chairs, ₹10/item/day, Available: Yes
  - Item: 100 plates, ₹8/item/day, Available: Yes
  ↓
Clicks "Send Request" for each vendor
  ↓
Specifies:
  - Items needed: 100 chairs
  - Pickup date: April 20, 2pm
  - Return date: April 20, 10pm
  - Payment method: Razorpay
  - Total: ₹1,000
  ↓
Vendors receive notification:
  "New order! 100 chairs needed April 20"
```

#### Step 4: View Confirmations
```
Hirer opens "My Events" section
  ↓
Event Status Dashboard shows:
  
  WORKERS (Applied: 8, Confirmed: waiting...)
  ├─ Worker 1 (Raj): ₹1,200 - Status: Applied (pending)
  ├─ Worker 2 (Priya): ₹1,200 - Status: Rejected
  ├─ Worker 3 (Arun): ₹1,200 - Status: Applied (pending)
  ├─ Worker 4 (Meera): ₹1,200 - Status: Applied (pending)
  ├─ Worker 5 (Vikram): ₹1,200 - Status: Confirmed ✓
  ├─ Worker 6 (Deepa): ₹1,200 - Status: Applied (pending)
  ├─ Worker 7 (Amit): ₹1,200 - Status: Confirmed ✓
  └─ Worker 8 (Neha): ₹1,200 - Status: Applied (pending)
  
  EQUIPMENT (Requested: 2, Confirmed: 1)
  ├─ Chairs (100 @ ₹10): ₹1,000 - Status: Confirmed ✓
  ├─ Plates (100 @ ₹8): ₹800 - Status: Pending
  
  Total Workers Confirmed: 2/5 needed
  Total Equipment Confirmed: 1/2 needed
  
  Status: NOT READY TO PAY (need 3 more workers, 1 more equipment)
```

#### Step 5: Review & Payment Trigger

After 24 hours (or all slots filled), Hirer reviews:
```
FINAL CONFIRMATIONS:
- Workers: 5 confirmed (Raj, Vikram, Deepa, Arun, Meera)
- Equipment: Chairs confirmed, Plates pending
- Status: READY TO PAY

Hirer clicks "Review Order"
  ↓
Shows breakdown:
  Total Cost:
  - Workers (5 × ₹1,200): ₹6,000
  - Equipment (Chairs): ₹1,000
  - Razorpay fee (2.99%): ₹210
  TOTAL: ₹7,210
  
  Note: "Payment will be charged when workers arrive at event location"
  
Hirer clicks "Confirm & Proceed to Payment"
  ↓
Razorpay payment page opens
  ↓
Hirer enters card details, UPI, or netbanking
  ↓
Status: AWAITING WORKER ARRIVAL
```

#### Step 6: Payment Processing (Triggered at Arrival)

```
Day of Event (April 20, 2pm):

1:50 PM: Worker Raj shows selfie + location
         Hirer gets notification: "Worker Raj has arrived"
         
1:55 PM: Hirer confirms in app: "Yes, I see Raj"
         Both confirmations complete ✓
         
1:56 PM: PAYMENT TRIGGERED
         Razorpay charges hirer: ₹7,210
         Money held in escrow
         
1:57 PM: Workers receive notification:
         "Payment confirmed! Your deposit (₹120) is secured.
          You'll receive ₹1,200 after event completion."

Event proceeds normally...

6:15 PM: Event ends, workers depart
```

#### Step 7: Event Completion & Money Release

```
6:30 PM: Hirer opens app, views event
         Clicks "Mark Event as Completed"
         
6:31 PM: Hirer can add notes/photos for workers
         
6:32 PM: System confirms: "Are you sure event is complete?"
         Hirer clicks "Confirm Completion"
         
6:33 PM: MONEY RELEASED
         - Each worker gets: ₹1,200 + ₹120 deposit = ₹1,320
         - Payment via UPI to worker's registered account
         - Vendor gets: ₹1,000 + refunds (if partially used)
         
6:34 PM: Both workers and vendor receive:
         "Payment received! Check your bank account in 2 minutes."
         
Payment confirmation email sent to all parties
```

#### Step 8: Dispute & Rating (24-hour window)

```
Within 24 hours, if disputes arise:

Example Dispute 1:
Worker Raj: "Event was cancelled, I showed up but nothing happened"
Hirer: "Event was confirmed, Raj worked the full 4 hours"

→ File dispute in app with evidence (photos, messages)
→ Admin reviews within 48 hours
→ Decision made, money released accordingly

Example Dispute 2:
Hirer: "Vendor delivered broken chairs"
Vendor: "Chairs were fine, you damaged them"

→ File dispute with photos of damage
→ Admin inspects photos, decides fault
→ Compensation calculated

After 24 hours with no disputes:
→ Case automatically closed
→ Money fully distributed
→ Rating window opens (if no disputes)

Both parties rate each other:
- Worker rates Hirer: Punctuality, Professionalism, Payment on time
- Hirer rates Worker: Quality, Punctuality, Communication
- Vendor rates Hirer: Fair payment, Equipment handling
- Hirer rates Vendor: Equipment quality, Delivery on time

Ratings visible to future users immediately after submission
```

---

### 2.2 WORKER FLOW (College Student seeking Gigs)

#### Step 1: Receive Notification

```
Worker (Raj) is at college/home

Push Notification arrives:
"New event! Servers needed April 20, 2-6pm
 ₹300/hr (₹1,200 total)
 Event: Sharma Wedding Reception
 Location: Erode City"

Worker opens notification → App opens to event details page
```

#### Step 2: View Event Details

```
Worker sees full event information:

EVENT DETAILS:
- Event name: Sharma Wedding Reception
- Date/Time: April 20, 2024, 2:00 PM - 6:00 PM (4 hours)
- Location: Erode City, Exact address provided
- Headcount: 100 people
- Event type: Wedding Reception

PAY DETAILS:
- Hourly rate: ₹300/hr
- Total hours: 4
- Total payment: ₹1,200
- 10% Deposit required: ₹120
- Deposit will be refunded after successful work completion

HIRER DETAILS:
- Name: Mr. Sharma
- Rating: 4.8/5 (from 12 events)
- Reviews: "Punctual, well-organized, pays on time"

EMPLOYMENT TERMS:
- Deposit deducted from payment
- Must arrive by 1:50 PM (10 mins early)
- Check-in required (selfie + GPS location)
- Both worker & hirer must confirm arrival
- Payment triggered when both confirm
- After event ends, hirer confirms completion
- Worker receives full payment + deposit within 24hrs

CANCELLATION POLICY:
- Cancel >2 hours before: Full deposit refund
- Cancel <2 hours before: Lose ₹50 from deposit
- No-show (>15 mins late): Lose entire ₹120 deposit
- Event cancelled by hirer: Worker keeps ₹50 (inconvenience fee)

Worker clicks: "Apply for This Job"
```

#### Step 3: Apply with Deposit Commitment

```
Worker sees payment popup:

"CONFIRM DEPOSIT PAYMENT"

Deposit Amount: ₹120 (10% of ₹1,200)

This deposit shows you're committed to this job.
If you complete the job successfully, you'll receive:
- Full salary: ₹1,200
- Deposit refund: ₹120
- Total: ₹1,320

If you don't show up or cancel <2 hours before:
- You lose the deposit: -₹120

Payment method:
□ UPI (Recommended)
□ Debit/Credit Card
□ Net Banking

Worker selects UPI and authorizes payment

↓ Deposit charged ₹120

✓ Application successful!

Worker receives notification:
"You're in! Event confirmed.
 Deposit (₹120) has been charged.
 Payment will be triggered April 20 at your arrival.
 You'll receive ₹1,320 after event completion.
 
 Next: Check in 10 mins before arrival."
```

#### Step 4: Day of Event - Check-In

```
April 20, 1:45 PM (Worker is on the way):

Worker receives SMS reminder:
"Event starts at 2pm! Send check-in in 5 mins"

1:50 PM: Worker arrives at event location

Worker opens app, clicks "Check In"
  ↓
App requests:
1. Selfie (face verification)
2. GPS location confirmation
3. Verbal confirmation: "I'm ready to work"

Worker takes selfie + confirms location
  ↓
Check-in submitted

Hirer receives notification:
"Worker Raj has checked in. 
 Confirm if worker is present?"

Hirer opens app, verifies worker is actually there
(visually or through video call)
  ↓
Hirer clicks "Confirm Worker Arrival"

Both confirmations complete ✓
  ↓
PAYMENT TRIGGERED
Money charged to hirer, held in escrow

Worker receives confirmation:
"Payment confirmed!
 Your deposit is secured in escrow.
 Work the event and you'll receive ₹1,320 after completion.
 
 Current status:
 - Salary confirmed: ₹1,200
 - Deposit: ₹120 (secured, will be refunded)"

Event proceeds for 4 hours...

6:00 PM: Event ends
```

#### Step 5: Event Completion & Payment

```
6:15 PM: Event ends, hirer marks "Event Complete"

6:20 PM: Worker receives notification:
"Event marked complete by hirer!
 Your payment is being processed.
 Estimated time: 2-5 minutes to your bank account"

6:25 PM: Payment received

Worker sees in app:
"Payment Received! ✓

Salary: ₹1,200
Deposit Refund: ₹120
Total: ₹1,320

Deposited to: [UPI ID] @ [Bank Name]

Thank you for working with us!
Please rate this event."

Worker rates hirer:
- Punctuality: ⭐⭐⭐⭐⭐
- Communication: ⭐⭐⭐⭐
- Fair Treatment: ⭐⭐⭐⭐⭐

Rating submitted
```

#### Step 6: Cancellation Flow (If Applicable)

```
Scenario: Worker needs to cancel on April 20, 1:00 PM (1 hour before)

Worker opens app, clicks "Cancel This Job"

App shows:

"CANCELLATION WARNING

Time to event: 1 hour
Your cancellation will result in:
- Lose deposit: -₹120
- Event marked cancelled: Hirer will be disappointed
- Impact on your rating: -1 star

Are you sure you want to cancel?"

Worker clicks "Yes, Cancel Job"

Cancellation processed:
- Deposit forfeited: ₹120 lost
- Status changed to "Cancelled"
- Hirer receives notification: "Worker Raj cancelled, you may need backup"

Next day, within 24 hours:
Worker can file appeal if cancellation was due to emergency
- Must submit proof (medical certificate, accident report, etc.)
- Admin reviews within 48 hours
- If approved: Deposit refunded
- If rejected: Deposit forfeited

Scenario: Worker cancels >2 hours before (11:50 AM for 2pm event)

App shows same warning, but:
"Cancellation >2 hours before:
- Lose: ₹60 (50% of deposit)
- Refund: ₹60 (50% of deposit)
- Net loss: ₹60"

Worker clicks confirm
  ↓
₹60 refunded to worker
₹60 forfeited as cancellation fee
```

---

### 2.3 VENDOR FLOW (Equipment Supplier)

#### Step 1: Receive Order Notification

```
Vendor (Plastic Chairs Company) at their shop

Push Notification:
"New Equipment Order!
 100 Chairs needed April 20, 2-10pm
 Expected payment: ₹1,000
 Pickup by: 2:00 PM"

Vendor opens notification
```

#### Step 2: View & Confirm Equipment

```
Vendor sees order details:

ORDER REQUEST:
- Item: Plastic Chairs
- Quantity: 100 units
- Pickup date: April 20, 2:00 PM
- Return date: April 20, 10:00 PM
- Rate: ₹10 per chair per day
- Total: ₹1,000
- Payment method: Razorpay (digital)

HIRER DETAILS:
- Name: Mr. Sharma
- Rating: 4.8/5 (from 12 events)
- Phone: [Number provided]
- Address: [Event location]

VENDOR INVENTORY CHECK:
Plastic Chairs available: 250 units
Reserved for other dates: 80 units
Available for April 20: 250 - 80 = 170 units
Requested: 100 units
Status: ✓ AVAILABLE

Vendor clicks: "Accept Order"
  ↓
Inventory locked:
- 100 chairs reserved for April 20
- Available now: 170 - 100 = 70 units

Vendor receives confirmation:
"Order accepted!
 100 chairs locked for April 20
 You'll receive payment when hirer confirms workers have arrived
 Expected payment: ₹1,000"

Hirer receives notification:
"Equipment confirmed! 100 chairs ready for pickup April 20 at 2pm"
```

#### Step 3: Day of Event - Delivery

```
April 20, 1:45 PM:

Vendor prepares 100 chairs for transport

1:55 PM: Vendor arrives at event location
         
         Vendor clicks "Arrived" in app
         
2:00 PM: Vendor begins unloading chairs

Hirer receives notification:
"Vendor has arrived with equipment"

Payment is already confirmed (when hirer paid)
Money is in escrow

Vendor unloads equipment
Event proceeds...

6:00 PM: Event ends, chairs collected
```

#### Step 4: Event Completion & Payment

```
6:30 PM: Hirer marks "Event Complete"

6:35 PM: Vendor receives notification:
"Payment released for your equipment!

Equipment rental: ₹1,000
Transport fee: ₹50 (included)
Platform commission (1%): -₹10
Total: ₹990

Deposited to: [Bank account]"

Payment processed within 2-5 minutes
```

#### Step 5: Cancellation & Compensation (If Applicable)

```
Scenario: Event cancelled after vendor arrives (2:30 PM)

Vendor equipment already at location

System calculates compensation:

"Event Cancelled - Equipment Already Arrived"

Vendor gets compensated:
- Setup fee: ₹100 (for showing up)
- Time worked: 30 mins = ₹150/hr = ₹75 (optional, if vendor helped setup)
- Transportation fee: ₹50
- Total compensation: ₹100 + ₹75 + ₹50 = ₹225

Formula applied:
Setup fee (₹100) + [Hours worked × ₹150/hr] + Transport (₹50)

Hirer charged this amount instead of full rental

Scenario: Event cancelled before vendor arrives (1:00 PM for 2pm pickup)

Vendor notified: "Event cancelled, no need to come"

Compensation:
- Inconvenience fee: ₹50 only (vendor wasted time preparing)

Total vendor receives: ₹50
```

---

## 3. PAYMENT FLOW (DETAILED)

### 3.1 Payment Timing & Triggers

```
PHASE 1: APPLICATION PHASE (Day -5 to Day -1)
├─ Worker applies → ₹120 deposit charged (10% commitment)
├─ Vendor accepts order → Inventory locked
└─ Hirer reviews confirmations

PHASE 2: CHECKOUT PHASE (Day 0, Morning)
├─ Hirer clicks "Confirm & Proceed"
├─ Razorpay payment page opens
├─ Hirer enters payment details
├─ Payment AUTHORIZED (not yet charged)
└─ Status: AWAITING EVENT DAY

PHASE 3: ARRIVAL VERIFICATION (Day 0, ~2pm)
├─ Worker sends selfie + GPS check-in
├─ Hirer confirms worker arrival in app
├─ Both confirmations complete ✓
├─ PAYMENT CAPTURED (money charged)
├─ Money moved to escrow (held by Razorpay)
└─ Status: PAYMENT CONFIRMED, AWAITING EVENT COMPLETION

PHASE 4: EVENT COMPLETION (Day 0, ~6pm)
├─ Event ends
├─ Hirer marks "Event Complete"
├─ NO disputes filed within 24 hours
├─ AUTO-RELEASE TRIGGERED
├─ Money distributed:
│  ├─ Workers: Get salary + deposit refund
│  ├─ Vendor: Get rental fee + transport
│  └─ Platform: Keep 1% commission
└─ Status: COMPLETED & SETTLED

PHASE 5: DISPUTE RESOLUTION (If Applicable)
├─ Hirer or Worker files dispute within 24 hours
├─ Money stays in escrow
├─ Admin reviews evidence (48-hour SLA)
├─ Decision made
├─ Money distributed based on resolution
└─ Status: DISPUTED → RESOLVED
```

### 3.2 Money Distribution (Detailed Example)

```
EXAMPLE ORDER:

Workers:
- 5 workers × ₹1,200 each = ₹6,000

Equipment:
- 100 chairs @ ₹10/day = ₹1,000

Hirer pays:
- Subtotal: ₹7,000
- Razorpay fee (2.99% + ₹0): ₹210
- Total charged: ₹7,210

===== MONEY IN ESCROW =====

Razorpay receives: ₹7,210

BREAKDOWN (What happens after event completes):

WORKERS RECEIVE:
- Worker 1: ₹1,200 (salary) + ₹120 (deposit) = ₹1,320
- Worker 2: ₹1,200 (salary) + ₹120 (deposit) = ₹1,320
- Worker 3: ₹1,200 (salary) + ₹120 (deposit) = ₹1,320
- Worker 4: ₹1,200 (salary) + ₹120 (deposit) = ₹1,320
- Worker 5: ₹1,200 (salary) + ₹120 (deposit) = ₹1,320
TOTAL TO WORKERS: ₹6,600

VENDOR RECEIVES:
- Equipment rental: ₹1,000
- Transport fee: ₹50 (included in rental)
- Subtotal: ₹1,050
- Platform commission (1%): -₹10
TOTAL TO VENDOR: ₹1,040

PLATFORM RECEIVES:
- Worker commission (1% of ₹6,000): ₹60
- Vendor commission (1% of ₹1,000): ₹10
- Razorpay processing fee: ₹210
TOTAL PLATFORM REVENUE: ₹280 (before costs)

EQUATION:
Hirer paid: ₹7,210
Workers get: ₹6,600
Vendor gets: ₹1,040
Platform (net after Razorpay fee): ₹280 - ₹210 = ₹70

Note: Platform also has 1% commission (~₹70) but that goes to operations
```

### 3.3 Payment Methods

```
FOR WORKERS:
- Primary: UPI (instant, preferred)
- Secondary: Debit card transfer (next day)
- Tertiary: Net banking (next day)
- NOT supported: Cash (all digital)

FOR VENDORS:
- Primary: Bank transfer to registered account (next day)
- Secondary: UPI if preferred (instant)
- NOT supported: Cash (all digital)

FOR HIRERS:
- Card (Credit/Debit)
- UPI
- Net Banking
- Wallet (PayTM, PhonePe)
- Not supporting: Cash

PAYMENT PROCESSING:
- Authorization: Instant (when hirer clicks "Confirm")
- Capture: When worker arrives (verified by both)
- Settlement: After event completion + 24-hour dispute window
- Processing time for disbursement: 2-5 minutes (UPI), next day (bank transfer)
```

---

## 4. CRITICAL FEATURES & RULES

### 4.1 Worker Deposit System

```
DEPOSIT AMOUNT:
- 10% of total payment commitment
- Minimum: ₹50 (if job <₹500)
- Maximum: ₹500 (capped per job)
- Charged when worker applies (before selection)

DEPOSIT REFUND CONDITION:
Worker gets full deposit back if:
- Arrives on time (within 15 mins of start time)
- Completes full shift duration
- No disputes filed against them
- Event completion confirmed by hirer

DEPOSIT FORFEITURE CONDITIONS:
Worker LOSES deposit if:
- No-show (doesn't arrive or >15 mins late)
- Cancels <2 hours before event
- Completes <50% of assigned hours

PARTIAL REFUND CONDITIONS:
Worker gets 50% of deposit back if:
- Cancels 2-24 hours before event (gets ₹60, loses ₹60)
- Arrives but leaves early with valid reason

DEPOSIT FORFEITURE APPEALS:
Worker can appeal deposit forfeiture within 7 days with:
- Medical emergency (hospital receipt)
- Accident/injury proof
- Family emergency (proof)
- Transportation failure (proof)

Admin reviews within 48 hours:
- Approved: Full deposit refunded
- Rejected: Forfeiture stands

NO EXCEPTIONS: Even after appeal, if rejected, deposit is lost permanently
```

### 4.2 Attendance Verification (Decision 1: Both Confirm)

```
VERIFICATION PROCESS:

Step 1: Worker Check-In (1:50 PM for 2:00 PM event)
├─ Worker opens "Check In" in app
├─ Requests:
│  ├─ Selfie (face recognition enabled)
│  ├─ GPS location (within 500m of event)
│  └─ Voice confirmation: "I'm ready to work"
├─ Photo + location sent to platform
└─ Worker receives: "Check-in submitted, awaiting hirer confirmation"

Step 2: Hirer Verification (1:55 PM)
├─ Hirer receives notification: "Worker has checked in"
├─ Hirer clicks to view:
│  ├─ Worker's selfie
│  ├─ Worker's GPS location (shown on map)
│  ├─ Event location (shown on map)
│  ├─ Distance between: 200m (acceptable)
├─ Hirer visually confirms: "Yes, this is the worker"
└─ Hirer clicks "Confirm Worker Arrival"

Step 3: Payment Trigger (1:56 PM)
├─ Both confirmations complete ✓
├─ System verifies:
│  ├─ Worker check-in timestamp: 1:50 PM
│  ├─ Within 15 mins of start time: Yes ✓
│  ├─ Hirer confirmation timestamp: 1:55 PM
│  └─ All required documents present: Yes ✓
├─ PAYMENT CAPTURED
├─ Money moved to escrow
└─ Status: PAYMENT CONFIRMED

WHY THIS PREVENTS FRAUD:
- Selfie + GPS prevents fake check-ins
- Time verification prevents early payment
- Hirer confirmation prevents worker scams
- Double confirmation = reliable attendance
```

### 4.3 Cancellation Rules (Decision 2: B + C)

```
CANCELLATION SCENARIOS & PENALTIES:

WORKER CANCELS >2 HOURS BEFORE:
├─ Deposit refunded: 50% (₹60 of ₹120)
├─ Cancellation fee kept: 50% (₹60)
└─ Worker impact: Slight penalty, minor reputation hit

WORKER CANCELS 2 HOURS - EVENT START:
├─ Deposit forfeited: 100% (₹120 lost)
├─ Cancellation fee: Full deposit
└─ Worker impact: Serious penalty, reputation hit

WORKER NO-SHOW (>15 MINS LATE):
├─ Deposit forfeited: 100% (₹120 lost)
├─ Additional penalty: -₹50 extra (total loss: ₹170)
├─ Reputation: -2 stars
├─ Account status: Warning (3 no-shows = suspension)
└─ Worker impact: Most severe penalty

HIRER CANCELS BEFORE VENDOR ARRIVES:
├─ Workers receive: Full deposit refund + ₹100 inconvenience fee
├─ Vendor receives: ₹50 (no transportation needed)
├─ Total hirer cost: ₹600 (5 workers) + ₹50 = ₹650
└─ Hirer impact: Significant cost

HIRER CANCELS AFTER VENDOR ARRIVES:
├─ Workers receive: Full salary + ₹100 inconvenience
├─ Vendor receives: ₹100 (setup) + ₹75 (30 mins work) + ₹50 (transport) = ₹225
├─ Total hirer cost: ₹6,000 (worker pay) + ₹100 (inconvenience) + ₹225 (vendor) = ₹6,325
└─ Hirer impact: Major cost (still cheaper than traditional agency)

VENDOR CANCELS:
├─ Hirer receives: Full refund for equipment
├─ Workers still get paid (hirer arranges backup)
├─ Vendor penalty: -₹100 fine + 2-star rating hit
├─ Reputation: Yellow flag on vendor profile
└─ Multiple cancellations: Vendor suspended
```

### 4.4 Dispute Resolution (Decision 3: Neutral Admin Arbitration with Transport Fee)

```
DISPUTE FILING:

Within 24 hours of event completion, either party can file dispute:

HIRER FILES DISPUTE:
Reasons:
├─ Worker no-showed (didn't arrive)
├─ Worker left early (didn't complete hours)
├─ Worker did poor quality work
├─ Equipment damaged by vendor
└─ Other (specify)

WORKER FILES DISPUTE:
Reasons:
├─ Event cancelled by hirer (unexpected)
├─ Paid less than promised
├─ Hirer promised bonus, didn't pay
├─ Unfairly marked "incomplete"
└─ Other (specify)

VENDOR FILES DISPUTE:
Reasons:
├─ Hirer damaged equipment
├─ Hirer didn't pay full amount
├─ Hirer returned items late (extra charges)
└─ Other (specify)

===== DISPUTE RESOLUTION PROCESS =====

Step 1: Filing (24-hour window)
├─ Disputing party opens app
├─ Selects "File Dispute"
├─ Chooses reason from list
├─ Uploads evidence:
│  ├─ Photos/videos
│  ├─ Chat messages
│  ├─ Receipts
│  └─ Witness statements (optional)
└─ Submits dispute

Step 2: Response (48-hour window)
├─ Other party receives notification
├─ Has 48 hours to respond with counter-evidence
├─ Submits:
│  ├─ Their side of story
│  ├─ Counter-evidence
│  └─ Witness testimonials
└─ Response deadline: 48 hours after dispute filed

Step 3: Admin Review (48-hour SLA)
├─ Admin assigned to case
├─ Reviews all evidence:
│  ├─ Photos/videos
│  ├─ Chat history
│  ├─ Timestamps
│  ├─ Previous ratings/behavior
│  └─ Platform history
├─ Calls parties if needed (30-min interviews)
└─ Decision made within 48 hours

Step 4: Resolution & Payment Adjustment
├─ Admin decision documented
├─ Money distributed based on ruling:
│
│ Scenario A: Worker "no-showed"
│ ├─ Evidence: Selfie + GPS verified, hirer confirmed
│ ├─ Outcome: Worker's deposit forfeited
│ ├─ Money to hirer: ₹120 (deposit) refunded
│ └─ Total hirer gets: ₹120 back of ₹6,000
│
│ Scenario B: Hirer claims "poor work"
│ ├─ Evidence: No photos, no specific complaints before event
│ ├─ Outcome: Subjective, hirer loses dispute
│ ├─ Money to worker: Full ₹1,320 (salary + deposit)
│ └─ Reasoning: Hirer had chance to stop payment mid-event
│
│ Scenario C: Equipment damaged
│ ├─ Evidence: Photos show damage, vendor says "existing"
│ ├─ Outcome: 50/50 split (both bear responsibility)
│ ├─ Money to vendor: ₹500 (50% of rental) + ₹50 (transport)
│ └─ Money refunded to hirer: ₹500 (50% of rental)
│
│ Scenario D: Vendor cancellation after arrival
│ ├─ Evidence: Check-in photos, hirer request to cancel
│ ├─ Outcome: Vendor gets full compensation
│ ├─ Money to vendor: ₹100 (setup) + ₹75 (30 mins) + ₹50 (transport) = ₹225
│ └─ Money refunded to hirer: ₹775 (remainder of ₹1,000)

Step 5: Payment Release
├─ Adjusted amounts calculated
├─ Money released from escrow
├─ All parties paid within 24 hours
└─ Case marked "RESOLVED"

Step 6: Appeal (7-day window)
├─ Either party can appeal admin decision
├─ Only if new evidence emerges
├─ Second admin reviews (escalation)
├─ Final decision is binding
└─ No further appeals allowed

DISPUTE SLA SUMMARY:
- Filing deadline: 24 hours after event
- Response window: 48 hours
- Admin decision: 48 hours (96 hours total from event)
- Payment: 24 hours after resolution
- Total time to settlement: ~5 days maximum
```

### 4.5 Transport Fee For Vendors (Decision 4)

```
TRANSPORT FEE STRUCTURE:

Applied when: Event cancelled AFTER vendor arrives

Fee Calculation:
├─ Base setup fee: ₹100 (for showing up and preparing)
├─ Hourly rate: ₹150/hr (half of worker rate, for setup/takedown work)
├─ Transportation fee: ₹50 (flat fee for transport cost)
└─ Total formula: ₹100 + (hours_worked × ₹150) + ₹50

Examples:

EXAMPLE 1: Event cancelled immediately after vendor arrives (2:00 PM)
├─ Setup time: 10 minutes
├─ Hours worked: ~0.17 hours
├─ Setup fee: ₹100
├─ Hourly compensation: 0.17 × ₹150 = ₹25
├─ Transport fee: ₹50
├─ Total vendor gets: ₹100 + ₹25 + ₹50 = ₹175

EXAMPLE 2: Event cancelled after vendor fully set up (2:30 PM)
├─ Setup time: 30 minutes
├─ Hours worked: 0.5 hours
├─ Setup fee: ₹100
├─ Hourly compensation: 0.5 × ₹150 = ₹75
├─ Transport fee: ₹50
├─ Total vendor gets: ₹100 + ₹75 + ₹50 = ₹225

EXAMPLE 3: Event cancelled after 1 hour of setup/execution
├─ Setup time: 1 hour
├─ Hours worked: 1 hour
├─ Setup fee: ₹100 (already included in hourly)
├─ Hourly compensation: 1 × ₹150 = ₹150
├─ Transport fee: ₹50
├─ Total vendor gets: ₹100 + ₹150 + ₹50 = ₹300

IMPORTANT NOTES:
- Setup fee (₹100) is paid regardless of work duration
- Hourly rate (₹150/hr) only charged for actual setup/work time
- Transport fee (₹50) always included if vendor goes on-site
- If cancelled BEFORE vendor departs: Vendor gets only ₹50 (transport fee waived)
- If cancelled but vendor hasn't started transport: Vendor gets ₹0

SYSTEM CALCULATION:
├─ Timestamp vendor "arrived": 2:00 PM
├─ Timestamp cancellation: 2:45 PM
├─ Duration: 45 minutes = 0.75 hours
├─ Auto-calculated: ₹100 + (0.75 × ₹150) + ₹50 = ₹262.50
└─ Rounded: ₹263

Payment processed automatically, vendor notified of breakdown
```

---

## 5. TECHNICAL ARCHITECTURE

### 5.1 System Components

```
FRONTEND LAYERS:
├─ Hirer App (React/Flutter Web)
│  ├─ Post event
│  ├─ Search workers & equipment
│  ├─ View confirmations
│  ├─ Payment review
│  ├─ Event tracking
│  └─ Ratings & disputes
│
├─ Worker App (Flutter Mobile)
│  ├─ Notifications
│  ├─ Event details
│  ├─ Apply & deposit
│  ├─ Check-in (selfie + GPS)
│  ├─ Payment status
│  └─ Earnings tracking
│
└─ Vendor App (React/Flutter Web)
   ├─ Order notifications
   ├─ Equipment management
   ├─ Confirm orders
   ├─ Payment tracking
   └─ Inventory management

BACKEND (Node.js + Express):
├─ User Management
│  ├─ Authentication (JWT)
│  ├─ Profile management
│  └─ RBAC (Hirer/Worker/Vendor roles)
│
├─ Event Management
│  ├─ Event CRUD
│  ├─ Event status tracking
│  └─ Event cancellation logic
│
├─ Worker Management
│  ├─ Worker profiles
│  ├─ Availability calendar
│  ├─ Application logic
│  └─ Attendance verification
│
├─ Vendor Management
│  ├─ Vendor profiles
│  ├─ Inventory management
│  ├─ Order confirmation
│  └─ Transport fee calculation
│
├─ Payment Engine
│  ├─ Deposit charging
│  ├─ Payment authorization
│  ├─ Escrow management
│  ├─ Dispute handling
│  └─ Auto-release logic
│
├─ Notification Engine
│  ├─ Push notifications
│  ├─ SMS alerts
│  ├─ Email confirmations
│  └─ Reminder system
│
└─ Rating & Dispute Engine
   ├─ Rating calculation
   ├─ Dispute filing
   ├─ Admin dashboard
   └─ Resolution tracking

DATABASE (PostgreSQL):
├─ users (id, email, phone, role, created_at)
├─ workers (user_id, skills[], rating, no_show_rate)
├─ vendors (user_id, business_name, gst_number)
├─ events (id, hirer_id, date, time, location, status)
├─ event_worker_requests (id, event_id, worker_id, rate, deposit, status)
├─ event_equipment_requests (id, event_id, vendor_id, item_id, quantity, status)
├─ payments (id, event_id, razorpay_payment_id, amount, status)
├─ disputes (id, event_id, filed_by, reason, status, resolution)
├─ ratings (id, event_id, rater_id, ratee_id, score)
└─ commission_ledger (id, event_id, recipient_id, amount, paid)

EXTERNAL SERVICES:
├─ Razorpay (Payment processing)
├─ Firebase (Push notifications)
├─ Twilio (SMS)
├─ AWS S3 (Photo storage)
└─ Google Maps (Location verification)
```

### 5.2 Database Schema (Key Tables)

```sql
-- EVENTS TABLE
CREATE TABLE events (
  id BIGINT PRIMARY KEY,
  hirer_id BIGINT NOT NULL,
  event_name VARCHAR(255),
  event_date DATE,
  start_time TIME,
  end_time TIME,
  location TEXT,
  headcount INT,
  event_type VARCHAR(50),
  status ENUM('draft', 'posted', 'pending_confirmations', 'ready_to_pay', 'payment_authorized', 'completed', 'cancelled'),
  created_at TIMESTAMP,
  FOREIGN KEY (hirer_id) REFERENCES users(id),
  INDEX (hirer_id, event_date)
);

-- EVENT WORKER REQUESTS
CREATE TABLE event_worker_requests (
  id BIGINT PRIMARY KEY,
  event_id BIGINT NOT NULL,
  worker_id BIGINT NOT NULL,
  hours_needed INT,
  hourly_rate DECIMAL(10,2),
  total_payment DECIMAL(10,2),
  deposit_amount DECIMAL(10,2),
  deposit_paid BOOLEAN,
  deposit_paid_at TIMESTAMP,
  status ENUM('requested', 'applied', 'deposit_pending', 'confirmed', 'rejected', 'cancelled'),
  cancellation_reason VARCHAR(255),
  cancellation_time TIMESTAMP,
  created_at TIMESTAMP,
  FOREIGN KEY (event_id) REFERENCES events(id),
  FOREIGN KEY (worker_id) REFERENCES workers(id),
  UNIQUE(event_id, worker_id),
  INDEX (worker_id, status)
);

-- PAYMENT RECORDS
CREATE TABLE payments (
  id BIGINT PRIMARY KEY,
  event_id BIGINT NOT NULL,
  razorpay_payment_id VARCHAR(255) UNIQUE,
  hirer_id BIGINT NOT NULL,
  total_amount DECIMAL(10,2),
  platform_fee DECIMAL(10,2),
  processing_fee DECIMAL(10,2),
  net_amount DECIMAL(10,2),
  status ENUM('pending', 'authorized', 'captured', 'released', 'refunded', 'disputed'),
  authorized_at TIMESTAMP,
  captured_at TIMESTAMP,
  released_at TIMESTAMP,
  created_at TIMESTAMP,
  FOREIGN KEY (event_id) REFERENCES events(id),
  FOREIGN KEY (hirer_id) REFERENCES users(id),
  INDEX (razorpay_payment_id)
);

-- ATTENDANCE VERIFICATION
CREATE TABLE attendance_verification (
  id BIGINT PRIMARY KEY,
  event_worker_request_id BIGINT NOT NULL,
  worker_checkin_selfie_url VARCHAR(500),
  worker_checkin_gps_lat DECIMAL(10,8),
  worker_checkin_gps_lng DECIMAL(11,8),
  worker_checkin_time TIMESTAMP,
  hirer_confirmation BOOLEAN,
  hirer_confirmation_time TIMESTAMP,
  status ENUM('pending', 'verified', 'failed'),
  created_at TIMESTAMP,
  FOREIGN KEY (event_worker_request_id) REFERENCES event_worker_requests(id),
  INDEX (event_worker_request_id)
);

-- DISPUTES
CREATE TABLE disputes (
  id BIGINT PRIMARY KEY,
  event_id BIGINT NOT NULL,
  filed_by_id BIGINT NOT NULL,
  filed_by_role ENUM('hirer', 'worker', 'vendor'),
  dispute_type VARCHAR(100),
  description TEXT,
  evidence_urls TEXT[],
  status ENUM('open', 'under_review', 'resolved', 'appealed', 'final'),
  admin_assigned_to INT,
  admin_notes TEXT,
  resolution_text TEXT,
  money_adjustment DECIMAL(10,2),
  filed_at TIMESTAMP,
  resolved_at TIMESTAMP,
  created_at TIMESTAMP,
  FOREIGN KEY (event_id) REFERENCES events(id),
  FOREIGN KEY (filed_by_id) REFERENCES users(id),
  INDEX (event_id, status)
);

-- COMMISSION LEDGER
CREATE TABLE commission_ledger (
  id BIGINT PRIMARY KEY,
  event_id BIGINT NOT NULL,
  recipient_id BIGINT NOT NULL,
  recipient_type ENUM('worker', 'vendor'),
  gross_amount DECIMAL(10,2),
  commission_rate DECIMAL(5,2),
  commission_amount DECIMAL(10,2),
  net_amount DECIMAL(10,2),
  paid BOOLEAN,
  paid_at TIMESTAMP,
  created_at TIMESTAMP,
  FOREIGN KEY (event_id) REFERENCES events(id),
  FOREIGN KEY (recipient_id) REFERENCES users(id),
  INDEX (event_id, recipient_id)
);
```

---

## 6. PROJECT TIMELINE (12 Weeks)

### Week 1-2: Foundation & Setup
```
├─ Database schema finalized
├─ API endpoints designed (40+ endpoints)
├─ Authentication system (JWT)
├─ User management (signup, profile, roles)
└─ Deliverable: Working login for all 3 user types
```

### Week 3-4: Event & Worker Management
```
├─ Event CRUD (create, read, update, delete)
├─ Worker profile management
├─ Availability calendar
├─ Worker search & filtering
├─ Application system (worker applies to event)
└─ Deliverable: Can post event, workers can apply
```

### Week 5-6: Equipment & Vendor Management
```
├─ Vendor profile management
├─ Inventory CRUD
├─ Equipment search
├─ Order confirmation system
├─ Inventory locking
└─ Deliverable: Can request equipment, vendors can confirm
```

### Week 7-8: Payment System
```
├─ Razorpay integration
├─ Deposit charging system
├─ Payment authorization
├─ Escrow management
├─ Payment capture (on arrival verification)
├─ Auto-release logic
└─ Deliverable: Full payment flow working
```

### Week 9-10: Attendance & Notifications
```
├─ Check-in system (selfie + GPS)
├─ Location verification
├─ Push notifications
├─ SMS reminders
├─ Attendance verification logic
└─ Deliverable: Workers can check in, payment triggers
```

### Week 11: Disputes & Ratings
```
├─ Dispute filing system
├─ Admin dashboard
├─ Dispute resolution SLA
├─ Rating system
├─ Rating display
└─ Deliverable: Can file disputes, rate after event
```

### Week 12: Testing & Deployment
```
├─ End-to-end testing
├─ Load testing
├─ Bug fixes
├─ Deployment to Play Store
├─ Deployment to App Store
└─ Deliverable: Live app deployed
```

---

## 7. SUCCESS METRICS

### Monthly KPIs to Track

```
WORKER METRICS:
├─ Total workers signed up: Target 200 by Month 3
├─ Active workers: Target 80% (160 workers)
├─ Avg workers per event: Target 5
├─ No-show rate: Target <5%
├─ Deposit forfeiture rate: Target <3%
├─ Cancellation rate: Target <5%
├─ Avg rating: Target 4.5+
└─ Repeat booking rate: Target >30%

VENDOR METRICS:
├─ Total vendors signed up: Target 30 by Month 3
├─ Active vendors: Target 80% (24 vendors)
├─ Equipment items listed: Target 500 items
├─ Overbooking incidents: Target 0
├─ Order acceptance rate: Target >90%
├─ Cancellation rate: Target <3%
├─ Avg rating: Target 4.5+
└─ Repeat booking rate: Target >40%

HIRER METRICS:
├─ Total hirers signed up: Target 150 by Month 3
├─ Successful bookings: Target 100 events
├─ Avg order value: Target ₹7,500+
├─ Payment success rate: Target >98%
├─ Dispute rate: Target <2%
├─ Repeat booking rate: Target >50%
└─ Avg satisfaction: Target 4.6+

PLATFORM METRICS:
├─ Total orders: Target 100 events by Month 3
├─ Gross bookings: Target ₹750,000 by Month 3
├─ Platform revenue (1%): Target ₹7,500 (excluding processing fees)
├─ Payment success rate: Target >98%
├─ Error rate: Target <0.5%
└─ Customer support tickets: Target <5% of orders
```

---

## 8. RISK MITIGATION

### Critical Risks & Mitigations

```
RISK 1: Worker no-show rate >10%
└─ Mitigation:
   ├─ Deposit system ($120) creates strong incentive
   ├─ Auto-suspend after 3 no-shows
   ├─ SMS reminders 1 hour before
   └─ Target: Keep rate <5%

RISK 2: Payment processing failure
└─ Mitigation:
   ├─ Idempotent payment IDs (prevent double-charges)
   ├─ Webhook verification (HMAC signing)
   ├─ Automatic retry logic
   ├─ 24/7 payment support
   └─ Target: >99% success rate

RISK 3: Vendor overbooking
└─ Mitigation:
   ├─ Hard inventory locks on confirmation
   ├─ Real-time availability checks
   ├─ Overselling prevention at database level
   └─ Target: 0 overbooking incidents

RISK 4: Dispute resolution backlog
└─ Mitigation:
   ├─ Clear 48-hour SLA for admin
   ├─ Multiple admin staff (hire as scale)
   ├─ Automated resolution for clear cases
   ├─ Escalation to senior admin if needed
   └─ Target: 95% resolved within SLA

RISK 5: Payment fraud / Chargebacks
└─ Mitigation:
   ├─ Webhook verification (prevent fake payments)
   ├─ Razorpay fraud detection
   ├─ Clear payment policies
   ├─ Documentation for disputes
   └─ Target: <0.5% chargeback rate
```

---

## 9. COMPLIANCE & LEGAL

### India-Specific Requirements

```
PAYMENT COMPLIANCE:
├─ RBI regulations: Use licensed payment processor (Razorpay ✓)
├─ GST: Applicable on platform services
│  ├─ 1% commission is service revenue
│  ├─ Covered under "Marketplace services"
│  └─ Collect, file, remit GST monthly
├─ TDS (Tax Deducted at Source): May apply if vendor income >10L
└─ PCI-DSS: Razorpay handles (we don't store card data)

DATA PROTECTION:
├─ DPDP Act (Digital Personal Data Protection): Comply with data minimization
├─ Privacy policy: Clearly state data collection & usage
├─ GPS data: Workers must consent to location tracking
├─ Right to deletion: Users can request data deletion
└─ Data retention: Delete after 6 months (unless in dispute)

LABOR COMPLIANCE:
├─ Workers are independent contractors (not employees)
├─ No minimum wage requirements apply
├─ Workers set their own rates
├─ No mandatory benefits required
├─ Accident insurance: Optional (can offer as premium feature)
└─ ESIC/EPF: Not applicable (contractors, not employees)

CONSUMER PROTECTION:
├─ Unfair Contract Terms Act: All terms must be fair & transparent
├─ Refund policy: Clear on website & app
├─ Grievance redressal: Public URL for complaint filing
├─ SLA commitments: 48-hour dispute resolution
└─ Prohibited practices: Clear terms against fraud, scams
```

---

## 10. GO-TO-MARKET STRATEGY (Phase 1)

### Weeks 1-4: Worker Recruitment

```
TARGET: 50 verified workers

CHANNELS:
├─ Stella Maris College (direct outreach)
├─ PSG Tech (campus partnerships)
├─ Local clubs (hospitality clubs)
├─ WhatsApp groups (student networks)
└─ Referral bonuses (₹200 per successful referral)

MESSAGING:
"Earn ₹300-400/hr on your own schedule.
 Zero commitment until you accept a job.
 Get paid same-day via UPI.
 Join 50+ students already earning on CaterConnect."

INCENTIVE:
├─ First 20 workers: ₹500 signing bonus
├─ Next 30 workers: ₹250 signing bonus
└─ After 50: Referral program only
```

### Weeks 1-4: Vendor Recruitment

```
TARGET: 10 active vendors

CHANNELS:
├─ Direct cold calls to equipment suppliers
├─ WhatsApp outreach to vendor networks
├─ LinkedIn outreach to business owners
└─ Chamber of Commerce (Erode)

MESSAGING:
"List your unused equipment and earn rent on-demand.
 Zero commission unless you rent.
 Get paid next-day via bank transfer.
 Guaranteed payments via digital platform."

INCENTIVE:
├─ Free listing for 100 items
├─ No commission for first 5 rentals
└─ Featured vendor badge (free promotion)
```

### Weeks 5-8: Hirer Recruitment

```
TARGET: 50 bookings

CHANNELS:
├─ Direct outreach to wedding organizers
├─ Corporate event planners
├─ College event committees
├─ Facebook/Instagram ads (₹10K budget)
└─ Referral from workers (organic)

MESSAGING:
"Book everything in one place.
 Save ₹1,500+ vs traditional agencies.
 Guaranteed workers + equipment.
 Pay only when workers arrive."

INCENTIVE:
├─ First 10 bookings: 15% discount
├─ Referral bonus: ₹500 per booking referred
└─ Loyalty: 10% off after 3 bookings
```

---

## 11. APPENDIX

### A. Definitions

```
DEPOSIT: 10% commitment amount charged when worker applies, refunded after successful completion

ESCROW: Money held by Razorpay (3rd party) until event completion, then distributed

GAIT VERIFICATION: Worker checked via selfie + GPS location to prove arrival

INVENTORY LOCK: Equipment marked as reserved, preventing other rentals on same date

NO-SHOW: Worker fails to arrive within 15 mins of scheduled start time

ON-SPOT CANCELLATION: Vendor cancels after arriving at event location

PAYMENT CAPTURE: Money charged to hirer's account (happens at worker arrival, not at checkout)

TRANSPORT FEE: ₹50 flat fee for vendor to cover vehicle costs to event location

NEUTRAL ARBITRATION: Both parties submit evidence, neutral admin decides (Decision 3 method)
```

### B. Contact & Support

```
HIRER SUPPORT:
- In-app chat: Available 9am-9pm
- Email: support@caterconnect.com
- Phone: +91-XXXX-XXXX-XXXX
- Response SLA: 2 hours

WORKER SUPPORT:
- In-app chat: Available 9am-9pm
- WhatsApp: For quick queries
- Phone: +91-XXXX-XXXX-XXXX
- Response SLA: 1 hour

VENDOR SUPPORT:
- In-app chat: Available 9am-9pm
- Email: vendor-support@caterconnect.com
- Phone: +91-XXXX-XXXX-XXXX
- Response SLA: 2 hours

DISPUTE ESCALATION:
- Escalation email: disputes@caterconnect.com
- SLA: Response within 24 hours
```

---

## FINAL SUMMARY

**CaterConnect v3.0** is a **complete, production-ready platform** with:

✅ Clear user flows for all 3 parties
✅ Fair payment & compensation structure
✅ Robust dispute resolution (Decision 3: Neutral Arbitration)
✅ Worker commitment system (10% deposit)
✅ Double-confirmation attendance verification
✅ Vendor transport fee calculation
✅ 12-week buildout timeline
✅ Compliance with India regulations
✅ Clear success metrics & KPIs

This PRD is ready for development. Next step: Begin architecture & API design.

**Status**: ✅ APPROVED FOR DEVELOPMENT
