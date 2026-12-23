; ============================================================================
; Function: sub_FFF65F8D
; Address:  0xFFF65F8D - 0xFFF65FB6 (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1FDEC (sub_FFF1FDE8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3587F (sub_FFF3587F) [Code_Near_Call]
; ============================================================================

sub_FFF65F8D:
  ; XREF IN: 0xFFF1FDEC(Code_Near_Call)
  FFF65F8D  FB42D61A0100      mov.l   #byte_11AD6, r4  ; XREF OUT: 0x00011AD6:byte_11AD6
  FFF65F93  F84401            mov.b   #1, [r4]
  FFF65F96  6605              mov.l   #0, r5
  FFF65F98  FB42401C0100      mov.l   #byte_11C40, r4  ; XREF OUT: 0x00011C40:byte_11C40
  FFF65F9E  C345              mov.b   r5, [r4]
  FFF65FA0  FB421B1C0100      mov.l   #byte_11C1B, r4  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF65FA6  C345              mov.b   r5, [r4]
  FFF65FA8  05D7F8FC          bsr.a   sub_FFF3587F  ; XREF OUT: 0xFFF3587F:sub_FFF3587F
  FFF65FAC  FB42801E0000      mov.l   #byte_1E80, r4  ; XREF OUT: 0x00001E80:byte_1E80
  FFF65FB2  3E4100            mov.l   #0, 4[r4]
  FFF65FB5  02                rts
