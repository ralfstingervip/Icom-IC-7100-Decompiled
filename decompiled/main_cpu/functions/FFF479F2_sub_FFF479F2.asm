; ============================================================================
; Function: sub_FFF479F2
; Address:  0xFFF479F2 - 0xFFF47A2A (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DC59 (sub_FFF4DC4D) [Code_Near_Call]
; ============================================================================

sub_FFF479F2:
  ; XREF IN: 0xFFF4DC59(Code_Near_Call)
  FFF479F2  6605              mov.l   #0, r5
  FFF479F4  FB4235E40000      mov.l   #byte_E435, r4  ; XREF OUT: 0x0000E435:byte_E435
  FFF479FA  C345              mov.b   r5, [r4]
  FFF479FC  FB4236E40000      mov.l   #byte_E436, r4  ; XREF OUT: 0x0000E436:byte_E436
  FFF47A02  C345              mov.b   r5, [r4]
  FFF47A04  FB424DE20000      mov.l   #byte_E24D, r4  ; XREF OUT: 0x0000E24D:byte_E24D
  FFF47A0A  C345              mov.b   r5, [r4]
  FFF47A0C  FB42AC390000      mov.l   #byte_39AC, r4  ; XREF OUT: 0x000039AC:byte_39AC
  FFF47A12  D345              mov.w   r5, [r4]
  FFF47A14  FB42A5E10000      mov.l   #byte_E1A5, r4  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF47A1A  C345              mov.b   r5, [r4]
  FFF47A1C  FB42A6E10000      mov.l   #byte_E1A6, r4  ; XREF OUT: 0x0000E1A6:byte_E1A6
  FFF47A22  5845              movu.b  [r4], r5
  FFF47A24  75251F            and     #1Fh, r5
  FFF47A27  C345              mov.b   r5, [r4]
  FFF47A29  02                rts
