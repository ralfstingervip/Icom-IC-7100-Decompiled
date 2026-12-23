; ============================================================================
; Function: sub_802FBA8
; Address:  0x0802FBA8 - 0x0802FBE2 (size=58 bytes, chunks=1)
; Callers (4):
;   <- 0x080367A4 (sub_8036142) [Code_Near_Call]
;   <- 0x0803D044 (sub_803CECC) [Code_Near_Call]
;   <- 0x08043B88 (sub_8043B1C) [Code_Near_Call]
;   <- 0x08043E48 (sub_8043CC4) [Code_Near_Call]
; ============================================================================

sub_802FBA8:
  ; XREF IN: 0x080367A4(Code_Near_Call), 0x0803D044(Code_Near_Call), 0x08043B88(Code_Near_Call), 0x08043E48(Code_Near_Call)
  0802FBA8  0021              MOVS    R1, #0
  0802FBAA  4278              LDRB    R2, [R0,#1]
  0802FBAC  A2F12103          SUB.W   R3, R2, #0x21 ; '!'
  0802FBB0  5E2B              CMP     R3, #0x5E ; '^'
  0802FBB2  14D2              BCS     loc_802FBDE  ; XREF OUT: 0x0802FBDE:loc_802FBDE
  0802FBB4  0078              LDRB    R0, [R0]
  0802FBB6  2F28              CMP     R0, #0x2F ; '/'
  0802FBB8  18BF              IT NE
  0802FBBA  0121              MOVNE   R1, #1
  0802FBBC  DFF8380A          LDR.W   R0, =0x8063AC0  ; XREF OUT: 0x080305F8:dword_80305F8
  0802FBC0  02EB4203          ADD.W   R3, R2, R2,LSL#1
  0802FBC4  4FF48D62          MOV.W   R2, #0x468
  0802FBC8  02FB0101          MLA.W   R1, R2, R1, R0
  0802FBCC  01EB8301          ADD.W   R1, R1, R3,LSL#2
  0802FBD0  A1F5C671          SUB.W   R1, R1, #0x18C
  0802FBD4  4A68              LDR     R2, [R1,#4]
  0802FBD6  1278              LDRB    R2, [R2]
  0802FBD8  0AB9              CBNZ    R2, loc_802FBDE  ; XREF OUT: 0x0802FBDE:loc_802FBDE
  0802FBDA  00F20C01          ADDW    R1, R0, #0xC
loc_802FBDE:
  ; XREF IN: 0x0802FBB2(Code_Near_Jump), 0x0802FBD8(Code_Near_Jump)
  0802FBDE  0846              MOV     R0, R1
  0802FBE0  7047              BX      LR
