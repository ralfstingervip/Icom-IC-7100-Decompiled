; ============================================================================
; Function: sub_80609C6
; Address:  0x080609C6 - 0x080609F6 (size=48 bytes, chunks=1)
; Callers (11):
;   <- 0x0806086E (sub_8060814) [Code_Near_Jump]
;   <- 0x08060952 (sub_8060932) [Code_Near_Jump]
;   <- 0x08060A16 (sub_80609F6) [Code_Near_Jump]
;   <- 0x08060A3A (sub_8060A1A) [Code_Near_Jump]
;   <- 0x08060A5E (sub_8060A3E) [Code_Near_Jump]
;   <- 0x08060A82 (sub_8060A62) [Code_Near_Jump]
;   <- 0x08060AA6 (sub_8060A86) [Code_Near_Jump]
;   <- 0x08060B12 (sub_8060AF2) [Code_Near_Jump]
;   <- 0x08060B36 (sub_8060B16) [Code_Near_Jump]
;   <- 0x08060C24 (sub_8060C04) [Code_Near_Jump]
;   <- 0x08060C48 (sub_8060C28) [Code_Near_Jump]
; Callees (2):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x080608E0 (sub_80608E0) [Code_Near_Jump]
; ============================================================================

sub_80609C6:
  ; XREF IN: 0x0806086E(Code_Near_Jump)
  080609C6  70B5              PUSH    {R4-R6,LR}
  080609C8  0446              MOV     R4, R0
  080609CA  0D46              MOV     R5, R1
  080609CC  1E46              MOV     R6, R3
  080609CE  0223              MOVS    R3, #2
  080609D0  0FF22062          ADR.W   R2, unk_8060FF4  ; XREF OUT: 0x08060FF4:unk_8060FF4
  080609D4  00F0AEF9          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080609D8  FF28              CMP     R0, #0xFF
  080609DA  01D0              BEQ     loc_80609E0  ; XREF OUT: 0x080609E0:loc_80609E0
  080609DC  7070              STRB    R0, [R6,#1]
  080609DE  70BD              POP     {R4-R6,PC}
loc_80609E0:
  ; XREF IN: 0x080609DA(Code_Near_Jump)
  080609E0  7078              LDRB    R0, [R6,#1]
  080609E2  FF28              CMP     R0, #0xFF
  080609E4  00D1              BNE     locret_80609E8  ; XREF OUT: 0x080609E8:locret_80609E8
  080609E6  00E0              B       loc_80609EA  ; XREF OUT: 0x080609EA:loc_80609EA
locret_80609E8:
  ; XREF IN: 0x080609E4(Code_Near_Jump)
  080609E8  70BD              POP     {R4-R6,PC}
loc_80609EA:
  ; XREF IN: 0x08060952(Code_Near_Jump), 0x080609E6(Code_Near_Jump), 0x08060A16(Code_Near_Jump), 0x08060A3A(Code_Near_Jump), 0x08060A5E(Code_Near_Jump), 0x08060A82(Code_Near_Jump), 0x08060AA6(Code_Near_Jump), 0x08060B12(Code_Near_Jump), ... (+3)
  080609EA  3246              MOV     R2, R6
  080609EC  2946              MOV     R1, R5
  080609EE  2046              MOV     R0, R4
  080609F0  BDE87040          POP.W   {R4-R6,LR}
  080609F4  74E7              B       sub_80608E0  ; XREF OUT: 0x080608E0:sub_80608E0
