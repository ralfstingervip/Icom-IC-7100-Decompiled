; ============================================================================
; Function: sub_FFF47120
; Address:  0xFFF47120 - 0xFFF4714D (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4618A (sub_FFF46159) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF46BE0 (sub_FFF46BE0) [Code_Near_Call]
;   -> 0xFFF4A2C6 (sub_FFF4A2C6) [Code_Near_Call]
;   -> 0xFFF470BC (sub_FFF470BC) [Code_Near_Call]
;   -> 0xFFF47168 (sub_FFF47168) [Code_Near_Jump]
; ============================================================================

sub_FFF47120:
  ; XREF IN: 0xFFF4618A(Code_Near_Call)
  FFF47120  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF47126  F457              btst    #7, [r5].b
  FFF47128  201D              beq.b   loc_FFF47145  ; XREF OUT: 0xFFF47145:loc_FFF47145
  FFF4712A  FB42D2380000      mov.l   #byte_38D2, r4  ; XREF OUT: 0x000038D2:byte_38D2
  FFF47130  F447              btst    #7, [r4].b
  FFF47132  2113              bne.b   loc_FFF47145  ; XREF OUT: 0xFFF47145:loc_FFF47145
  FFF47134  FB121BE20000      mov.l   #byte_E21B, r1  ; XREF OUT: 0x0000E21B:byte_E21B
  FFF4713A  39A6FA            bsr.w   sub_FFF46BE0  ; XREF OUT: 0xFFF46BE0:sub_FFF46BE0
  FFF4713D  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF47143  F05F              bclr    #7, [r5].b
loc_FFF47145:
  ; XREF IN: 0xFFF47128(Code_Near_Jump), 0xFFF47132(Code_Near_Jump)
  FFF47145  398131            bsr.w   sub_FFF4A2C6  ; XREF OUT: 0xFFF4A2C6:sub_FFF4A2C6
  FFF47148  3974FF            bsr.w   sub_FFF470BC  ; XREF OUT: 0xFFF470BC:sub_FFF470BC
  FFF4714B  2E1D              bra.b   sub_FFF47168  ; XREF OUT: 0xFFF47168:sub_FFF47168
