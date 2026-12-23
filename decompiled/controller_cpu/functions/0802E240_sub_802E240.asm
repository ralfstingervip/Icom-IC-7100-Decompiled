; ============================================================================
; Function: sub_802E240
; Address:  0x0802E240 - 0x0802E2C2 (size=130 bytes, chunks=1)
; Callers (4):
;   <- 0x0803B064 (sub_803AF92) [Code_Near_Call]
;   <- 0x0803B0CE (sub_803AF92) [Code_Near_Call]
;   <- 0x0803B178 (sub_803AF92) [Code_Near_Call]
;   <- 0x0803B1C4 (sub_803AF92) [Code_Near_Call]
; ============================================================================

sub_802E240:
  ; XREF IN: 0x0803B064(Code_Near_Call), 0x0803B0CE(Code_Near_Call), 0x0803B178(Code_Near_Call), 0x0803B1C4(Code_Near_Call)
  0802E240  0A28              CMP     R0, #0xA
  0802E242  3DD3              BCC     locret_802E2C0  ; XREF OUT: 0x0802E2C0:locret_802E2C0
  0802E244  A0F13001          SUB.W   R1, R0, #0x30 ; '0'
  0802E248  C9B2              UXTB    R1, R1
  0802E24A  0A29              CMP     R1, #0xA
  0802E24C  01D2              BCS     loc_802E252  ; XREF OUT: 0x0802E252:loc_802E252
  0802E24E  0846              MOV     R0, R1
  0802E250  7047              BX      LR
loc_802E252:
  ; XREF IN: 0x0802E24C(Code_Near_Jump)
  0802E252  2E28              CMP     R0, #0x2E ; '.'
  0802E254  01D1              BNE     loc_802E25A  ; XREF OUT: 0x0802E25A:loc_802E25A
  0802E256  0A20              MOVS    R0, #0xA
  0802E258  7047              BX      LR
loc_802E25A:
  ; XREF IN: 0x0802E254(Code_Near_Jump)
  0802E25A  2B28              CMP     R0, #0x2B ; '+'
  0802E25C  01D1              BNE     loc_802E262  ; XREF OUT: 0x0802E262:loc_802E262
  0802E25E  0B20              MOVS    R0, #0xB
  0802E260  7047              BX      LR
loc_802E262:
  ; XREF IN: 0x0802E25C(Code_Near_Jump)
  0802E262  2D28              CMP     R0, #0x2D ; '-'
  0802E264  01D1              BNE     loc_802E26A  ; XREF OUT: 0x0802E26A:loc_802E26A
  0802E266  0C20              MOVS    R0, #0xC
  0802E268  7047              BX      LR
loc_802E26A:
  ; XREF IN: 0x0802E264(Code_Near_Jump)
  0802E26A  4128              CMP     R0, #0x41 ; 'A'
  0802E26C  18BF              IT NE
  0802E26E  6128              CMPNE   R0, #0x61 ; 'a'
  0802E270  01D1              BNE     loc_802E276  ; XREF OUT: 0x0802E276:loc_802E276
  0802E272  0D20              MOVS    R0, #0xD
  0802E274  7047              BX      LR
loc_802E276:
  ; XREF IN: 0x0802E270(Code_Near_Jump)
  0802E276  4228              CMP     R0, #0x42 ; 'B'
  0802E278  18BF              IT NE
  0802E27A  6228              CMPNE   R0, #0x62 ; 'b'
  0802E27C  01D1              BNE     loc_802E282  ; XREF OUT: 0x0802E282:loc_802E282
  0802E27E  0E20              MOVS    R0, #0xE
  0802E280  7047              BX      LR
loc_802E282:
  ; XREF IN: 0x0802E27C(Code_Near_Jump)
  0802E282  4328              CMP     R0, #0x43 ; 'C'
  0802E284  18BF              IT NE
  0802E286  6328              CMPNE   R0, #0x63 ; 'c'
  0802E288  01D1              BNE     loc_802E28E  ; XREF OUT: 0x0802E28E:loc_802E28E
  0802E28A  0F20              MOVS    R0, #0xF
  0802E28C  7047              BX      LR
loc_802E28E:
  ; XREF IN: 0x0802E288(Code_Near_Jump)
  0802E28E  4428              CMP     R0, #0x44 ; 'D'
  0802E290  18BF              IT NE
  0802E292  6428              CMPNE   R0, #0x64 ; 'd'
  0802E294  01D1              BNE     loc_802E29A  ; XREF OUT: 0x0802E29A:loc_802E29A
  0802E296  1020              MOVS    R0, #0x10
  0802E298  7047              BX      LR
loc_802E29A:
  ; XREF IN: 0x0802E294(Code_Near_Jump)
  0802E29A  4528              CMP     R0, #0x45 ; 'E'
  0802E29C  18BF              IT NE
  0802E29E  6528              CMPNE   R0, #0x65 ; 'e'
  0802E2A0  01D1              BNE     loc_802E2A6  ; XREF OUT: 0x0802E2A6:loc_802E2A6
  0802E2A2  1120              MOVS    R0, #0x11
  0802E2A4  7047              BX      LR
loc_802E2A6:
  ; XREF IN: 0x0802E2A0(Code_Near_Jump)
  0802E2A6  4D28              CMP     R0, #0x4D ; 'M'
  0802E2A8  18BF              IT NE
  0802E2AA  6D28              CMPNE   R0, #0x6D ; 'm'
  0802E2AC  01D1              BNE     loc_802E2B2  ; XREF OUT: 0x0802E2B2:loc_802E2B2
  0802E2AE  1220              MOVS    R0, #0x12
  0802E2B0  7047              BX      LR
loc_802E2B2:
  ; XREF IN: 0x0802E2AC(Code_Near_Jump)
  0802E2B2  4B28              CMP     R0, #0x4B ; 'K'
  0802E2B4  18BF              IT NE
  0802E2B6  6B28              CMPNE   R0, #0x6B ; 'k'
  0802E2B8  01D1              BNE     loc_802E2BE  ; XREF OUT: 0x0802E2BE:loc_802E2BE
  0802E2BA  1320              MOVS    R0, #0x13
  0802E2BC  7047              BX      LR
loc_802E2BE:
  ; XREF IN: 0x0802E2B8(Code_Near_Jump)
  0802E2BE  FF20              MOVS    R0, #0xFF
locret_802E2C0:
  ; XREF IN: 0x0802E242(Code_Near_Jump)
  0802E2C0  7047              BX      LR
