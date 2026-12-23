; ============================================================================
; Function: sub_80315E4
; Address:  0x080315E4 - 0x08031622 (size=62 bytes, chunks=1)
; Callers (3):
;   <- 0x08030EBA (sub_8030E6A) [Code_Near_Call]
;   <- 0x0806440C (sub_80643B8) [Code_Near_Call]
;   <- 0x08066B54 (sub_8066AB6) [Code_Near_Call]
; Callees (5):
;   -> 0x080316FC (sub_80316FC) [Code_Near_Call]
;   -> 0x080317C8 (sub_80317C8) [Code_Near_Call]
;   -> 0x0803173C (sub_803173C) [Code_Near_Call]
;   -> 0x08031622 (sub_8031622) [Code_Near_Call]
;   -> 0x08031650 (sub_8031650) [Code_Near_Jump]
; ============================================================================

sub_80315E4:
  ; XREF IN: 0x08030EBA(Code_Near_Call), 0x0806440C(Code_Near_Call), 0x08066B54(Code_Near_Call)
  080315E4  10B5              PUSH    {R4,LR}
  080315E6  DFF8B044          LDR.W   R4, =word_20001F10  ; XREF OUT: 0x08031A98:off_8031A98, 0x20001F10:word_20001F10
  080315EA  E078              LDRB    R0, [R4,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
  080315EC  0228              CMP     R0, #2
  080315EE  05D3              BCC     loc_80315FC  ; XREF OUT: 0x080315FC:loc_80315FC
  080315F0  00F084F8          BL      sub_80316FC  ; XREF OUT: 0x080316FC:sub_80316FC
  080315F4  00F0E8F8          BL      sub_80317C8  ; XREF OUT: 0x080317C8:sub_80317C8
  080315F8  0020              MOVS    R0, #0
  080315FA  E070              STRB    R0, [R4,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
loc_80315FC:
  ; XREF IN: 0x080315EE(Code_Near_Jump)
  080315FC  A079              LDRB    R0, [R4,#(word_20001F16 - 0x20001F10)]  ; XREF OUT: 0x20001F16:word_20001F16
  080315FE  0C28              CMP     R0, #0xC
  08031600  05D3              BCC     loc_803160E  ; XREF OUT: 0x0803160E:loc_803160E
  08031602  0321              MOVS    R1, #3
  08031604  0020              MOVS    R0, #0
  08031606  00F099F8          BL      sub_803173C  ; XREF OUT: 0x0803173C:sub_803173C
  0803160A  0020              MOVS    R0, #0
  0803160C  A071              STRB    R0, [R4,#(word_20001F16 - 0x20001F10)]  ; XREF OUT: 0x20001F16:word_20001F16
loc_803160E:
  ; XREF IN: 0x08031600(Code_Near_Jump)
  0803160E  E079              LDRB    R0, [R4,#(word_20001F16+1 - 0x20001F10)]  ; XREF OUT: 0x20001F17
  08031610  1828              CMP     R0, #0x18
  08031612  03D3              BCC     loc_803161C  ; XREF OUT: 0x0803161C:loc_803161C
  08031614  00F005F8          BL      sub_8031622  ; XREF OUT: 0x08031622:sub_8031622
  08031618  0020              MOVS    R0, #0
  0803161A  E071              STRB    R0, [R4,#(word_20001F16+1 - 0x20001F10)]  ; XREF OUT: 0x20001F17
loc_803161C:
  ; XREF IN: 0x08031612(Code_Near_Jump)
  0803161C  BDE81040          POP.W   {R4,LR}
  08031620  16E0              B       sub_8031650  ; XREF OUT: 0x08031650:sub_8031650
