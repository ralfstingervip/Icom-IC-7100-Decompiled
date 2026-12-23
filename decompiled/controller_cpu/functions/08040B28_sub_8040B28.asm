; ============================================================================
; Function: sub_8040B28
; Address:  0x08040B28 - 0x08040B4C (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0x08032AAC (sub_8032A94) [Code_Near_Call]
;   <- 0x08032ABE (sub_8032A94) [Code_Near_Call]
; ============================================================================

sub_8040B28:
  ; XREF IN: 0x08032AAC(Code_Near_Call), 0x08032ABE(Code_Near_Call)
  08040B28  30B4              PUSH    {R4,R5}
  08040B2A  0023              MOVS    R3, #0
  08040B2C  06E0              B       loc_8040B3C  ; XREF OUT: 0x08040B3C:loc_8040B3C
loc_8040B2E:
  ; XREF IN: 0x08040B3E(Code_Near_Jump)
  08040B2E  10F8014B          LDRB.W  R4, [R0],#1
  08040B32  11F8015B          LDRB.W  R5, [R1],#1
  08040B36  AC42              CMP     R4, R5
  08040B38  05D1              BNE     loc_8040B46  ; XREF OUT: 0x08040B46:loc_8040B46
  08040B3A  5B1C              ADDS    R3, R3, #1
loc_8040B3C:
  ; XREF IN: 0x08040B2C(Code_Near_Jump)
  08040B3C  9342              CMP     R3, R2
  08040B3E  F6DB              BLT     loc_8040B2E  ; XREF OUT: 0x08040B2E:loc_8040B2E
  08040B40  9A42              CMP     R2, R3
  08040B42  08BF              IT EQ
  08040B44  5B1C              ADDEQ   R3, R3, #1
loc_8040B46:
  ; XREF IN: 0x08040B38(Code_Near_Jump)
  08040B46  1846              MOV     R0, R3
  08040B48  30BC              POP     {R4,R5}
  08040B4A  7047              BX      LR
