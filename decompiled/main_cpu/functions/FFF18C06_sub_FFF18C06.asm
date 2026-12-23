; ============================================================================
; Function: sub_FFF18C06
; Address:  0xFFF18C06 - 0xFFF18C26 (size=32 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF18C62 (sub_FFF18C60) [Code_Near_Call]
;   <- 0xFFF1C29A (sub_FFF1C280) [Code_Near_Call]
;   <- 0xFFF3CA6B (sub_FFF3CA6B) [Code_Near_Jump]
; ============================================================================

sub_FFF18C06:
  ; XREF IN: 0xFFF18C62(Code_Near_Call), 0xFFF1C29A(Code_Near_Call), 0xFFF3CA6B(Code_Near_Jump)
  FFF18C06  FB3226C30000      mov.l   #byte_C326, r3  ; XREF OUT: 0x0000C326:byte_C326
  FFF18C0C  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF18C12  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF18C18  C43406            mov.b   [r3], 6[r4]
  FFF18C1B  C5340105          mov.b   1[r3], 5[r4]
  FFF18C1F  C5340204          mov.b   2[r3], 4[r4]
  FFF18C23  F054              bset    #4, [r5].b
  FFF18C25  02                rts
