; ============================================================================
; Function: sub_FFF552C0
; Address:  0xFFF552C0 - 0xFFF552EC (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34644 (sub_FFF34640) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF55DAF (sub_FFF55DAF) [Code_Near_Call]
; ============================================================================

sub_FFF552C0:
  ; XREF IN: 0xFFF34644(Code_Near_Call)
  FFF552C0  FBF21AF20000      mov.l   #byte_F21A, r15  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF552C6  59F502            movu.b  2[r15], r5
  FFF552C9  FB427CF20000      mov.l   #byte_F27C, r4  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF552CF  6435              and     #3, r5
  FFF552D1  FEC543            movu.b  [r5, r4], r3
  FFF552D4  59F201            movu.b  1[r15], r2
  FFF552D7  FB12EBF10000      mov.l   #byte_F1EB, r1  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF552DD  6604              mov.l   #0, r4
  FFF552DF  39D00A            bsr.w   sub_FFF55DAF  ; XREF OUT: 0xFFF55DAF:sub_FFF55DAF
  FFF552E2  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF552E8  F15667            bset    #6, 67h[r5].b
  FFF552EB  02                rts
