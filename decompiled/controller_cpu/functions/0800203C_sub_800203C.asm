; ============================================================================
; Function: sub_800203C
; Address:  0x0800203C - 0x080020CA (size=142 bytes, chunks=1)
; Callers (5):
;   <- 0x08001B1C (sub_8001AF4) [Code_Near_Call]
;   <- 0x08031A10 (sub_8031886) [Code_Near_Call]
;   <- 0x08032242 (sub_803217C) [Code_Near_Call]
;   <- 0x080325C6 (sub_80325A0) [Code_Near_Call]
;   <- 0x08066AFC (sub_8066AB6) [Code_Near_Call]
; ============================================================================

sub_800203C:
  ; XREF IN: 0x08001B1C(Code_Near_Call), 0x08031A10(Code_Near_Call), 0x08032242(Code_Near_Call), 0x080325C6(Code_Near_Call), 0x08066AFC(Code_Near_Call)
  0800203C  10B4              PUSH    {R4}
  0800203E  0388              LDRH    R3, [R0]
  08002040  DFF8D023          LDR.W   R2, =unk_40012C00  ; XREF OUT: 0x08002414:off_8002414, 0x40012C00:unk_40012C00
  08002044  9042              CMP     R0, R2
  08002046  1CBF              ITT NE
  08002048  DFF8E043          LDRNE.W R4, =unk_40013400  ; XREF OUT: 0x0800242C:off_800242C, 0x40013400:unk_40013400
  0800204C  A042              CMPNE   R0, R4
  0800204E  0ED0              BEQ     loc_800206E  ; XREF OUT: 0x0800206E:loc_800206E
  08002050  B0F1804F          CMP.W   R0, #0x40000000
  08002054  1CBF              ITT NE
  08002056  DFF8C043          LDRNE.W R4, =TIM3_CR1  ; XREF OUT: 0x08002418:off_8002418, 0x40000400:TIM3_CR1
  0800205A  A042              CMPNE   R0, R4
  0800205C  07D0              BEQ     loc_800206E  ; XREF OUT: 0x0800206E:loc_800206E
  0800205E  DFF8BC43          LDR.W   R4, =TIM4_CR1  ; XREF OUT: 0x0800241C:off_800241C, 0x40000800:TIM4_CR1
  08002062  A042              CMP     R0, R4
  08002064  1CBF              ITT NE
  08002066  DFF8B843          LDRNE.W R4, =TIM5_CR1  ; XREF OUT: 0x08002420:off_8002420, 0x40000C00:TIM5_CR1
  0800206A  A042              CMPNE   R0, R4
  0800206C  04D1              BNE     loc_8002078  ; XREF OUT: 0x08002078:loc_8002078
loc_800206E:
  ; XREF IN: 0x0800204E(Code_Near_Jump), 0x0800205C(Code_Near_Jump)
  0800206E  4FF68F74          MOVW    R4, #0xFF8F
  08002072  2340              ANDS    R3, R4
  08002074  4C88              LDRH    R4, [R1,#2]
  08002076  2343              ORRS    R3, R4
loc_8002078:
  ; XREF IN: 0x0800206C(Code_Near_Jump)
  08002078  DFF8A843          LDR.W   R4, =TIM6_CR1  ; XREF OUT: 0x08002424:off_8002424, 0x40001000:TIM6_CR1
  0800207C  A042              CMP     R0, R4
  0800207E  1CBF              ITT NE
  08002080  DFF8A443          LDRNE.W R4, =TIM7_CR1  ; XREF OUT: 0x08002428:off_8002428, 0x40001400:TIM7_CR1
  08002084  A042              CMPNE   R0, R4
  08002086  04D0              BEQ     loc_8002092  ; XREF OUT: 0x08002092:loc_8002092
  08002088  4FF6FF44          MOVW    R4, #0xFCFF
  0800208C  2340              ANDS    R3, R4
  0800208E  CC88              LDRH    R4, [R1,#6]
  08002090  2343              ORRS    R3, R4
loc_8002092:
  ; XREF IN: 0x08002086(Code_Near_Jump)
  08002092  0380              STRH    R3, [R0]
  08002094  8B88              LDRH    R3, [R1,#4]
  08002096  8385              STRH    R3, [R0,#0x2C]
  08002098  0B88              LDRH    R3, [R1]
  0800209A  0385              STRH    R3, [R0,#0x28]
  0800209C  9042              CMP     R0, R2
  0800209E  1CBF              ITT NE
  080020A0  DFF88823          LDRNE.W R2, =unk_40013400  ; XREF OUT: 0x0800242C:off_800242C, 0x40013400:unk_40013400
  080020A4  9042              CMPNE   R0, R2
  080020A6  0AD0              BEQ     loc_80020BE  ; XREF OUT: 0x080020BE:loc_80020BE
  080020A8  DFF89C23          LDR.W   R2, =unk_40014000  ; XREF OUT: 0x08002448:off_8002448, 0x40014000:unk_40014000
  080020AC  9042              CMP     R0, R2
  080020AE  1FBF              ITTTT NE
  080020B0  DFF89823          LDRNE.W R2, =unk_40014400  ; XREF OUT: 0x0800244C:off_800244C, 0x40014400:unk_40014400
  080020B4  9042              CMPNE   R0, R2
  080020B6  DFF89823          LDRNE.W R2, =unk_40014800  ; XREF OUT: 0x08002450:off_8002450, 0x40014800:unk_40014800
  080020BA  9042              CMPNE   R0, R2
  080020BC  01D1              BNE     loc_80020C2  ; XREF OUT: 0x080020C2:loc_80020C2
loc_80020BE:
  ; XREF IN: 0x080020A6(Code_Near_Jump)
  080020BE  097A              LDRB    R1, [R1,#8]
  080020C0  0186              STRH    R1, [R0,#0x30]
loc_80020C2:
  ; XREF IN: 0x080020BC(Code_Near_Jump)
  080020C2  0121              MOVS    R1, #1
  080020C4  8182              STRH    R1, [R0,#0x14]
  080020C6  10BC              POP     {R4}
  080020C8  7047              BX      LR
