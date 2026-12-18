# Lab L4 — Answers (TH)

ชื่อ-สกุล: (กรอกชื่อ-สกุลของคุณ)
รหัสนักศึกษา: 67124875
ลิงก์ repo: (เพิ่มลิงก์หลัง push)

## Q1 · Story สู่โค้ด

Home แสดงรายการงานและเป็นจุดเริ่มของ navigation (S1) ปุ่ม + เปิด Add ด้วย `Navigator.push` ใน `_openAdd`; Add ส่ง `Task` กลับด้วย `Navigator.pop(context, Task(title))` (S2) เมื่อแตะแถว Home ส่ง `Task` เข้า Detail ผ่าน constructor; ปุ่ม Mark done ส่ง `true` กลับ Home (S3) ส่วน Detail บันทึกการเปลี่ยนสถานะแอปและ dispose listener (S4) ตัวอย่างลูกศร Add → Home: `Navigator.push<Task>` ใน `home_screen.dart` รอค่าที่ `Navigator.pop(context, Task(title))` ใน `add_screen.dart`.

## Q2 · การไหลของข้อมูล

Detail ต้องได้รับ Task ที่จะแสดง จึงรับผ่าน constructor อย่างชัดเจน ส่วน Home เป็นเจ้าของรายการและรอผลจากหน้าที่เปิดด้วย `await` เพื่อปรับ state ในจุดเดียว เมื่อกด back ปกติ route คืน `null`; `_openAdd` ตรวจ null และไม่เพิ่มงาน ส่วน back จาก Detail ก็คืน `null`, ไม่เท่ากับ `true`, จึงไม่เปลี่ยนสถานะ งานจะ Done เมื่อ Detail ส่ง `true` และ Home ตั้ง `task.done = true` ใน `setState`.

## Q3 · Lifecycle

ลำดับที่คาดจากการทดสอบ: `Detail: initState` → `App: paused` → `Detail: dispose` เมื่อเปิด Detail, ส่งแอปไป background แล้วกลับมาและ pop หน้า Detail listener รายงาน pause ก่อนหน้า Detail ถูก dispose ให้วาง log จริงจากการทดสอบบนอุปกรณ์ไว้ที่นี่: (วาง log จริง)

แอปจริงควรบันทึกข้อมูลที่เปลี่ยนแปลงแต่ยังไม่ได้บันทึก เช่น draft หรือสถานะงาน ลง storage ที่เหมาะสมใน `onPause` เพื่อไม่ให้ข้อมูลหายเมื่อระบบพักหรือปิดแอป

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | + → พิมพ์ “Lab report” → Enter | แถวใหม่ “Lab report” สถานะ Open | (กรอกผลหลังรัน) |
| Boundary | + → พิมพ์แต่ช่องว่าง → Enter | อยู่หน้า Add ไม่มีอะไรเพิ่ม | (กรอกผลหลังรัน) |
| Failure | + → กดลูกศร back โดยไม่พิมพ์ | กลับ Home ลิสต์ไม่เปลี่ยน ไม่ crash | (กรอกผลหลังรัน) |
| Normal | แตะแถว → Mark done | แถวนั้นแสดง Done | (กรอกผลหลังรัน) |
| Lifecycle | เปิดแถว → ปุ่ม Home → เปิดแอปอีกครั้ง → back | initState → paused → dispose | (กรอก log จริงหลังรันบนอุปกรณ์) |

## การใช้ AI

ใช้ OpenAI Codex ช่วยวิเคราะห์ starter code, เติมโค้ดตามข้อกำหนดใน README และเตรียมคำตอบ/โครงสร้างไฟล์ส่งงาน ผู้ส่งควรตรวจทานและเติมผลทดสอบจริง ชื่อ-สกุล และลิงก์ repo ด้วยตนเอง.
