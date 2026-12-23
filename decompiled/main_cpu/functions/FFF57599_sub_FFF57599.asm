; ============================================================================
; Function: sub_FFF57599
; Address:  0xFFF57599 - 0xFFF575B1 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4D793 (sub_FFF4D765) [Code_Near_Call]
; ============================================================================

sub_FFF57599:
  ; XREF IN: 0xFFF4D793(Code_Near_Call)
  FFF57599  5B23              movu.b  r2, r3
  FFF5759B  755310            cmp     #10h, r3
  FFF5759E  2505              bleu.b  loc_FFF575A3  ; XREF OUT: 0xFFF575A3:loc_FFF575A3
  FFF575A0  754310            mov.l   #10h, r3
loc_FFF575A3:
  ; XREF IN: 0xFFF5759E(Code_Near_Jump)
  FFF575A3  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF575A9  A8CD              mov.l   0Ch[r4], r5
  FFF575AB  715265            add     #65h, r5, r2 ; 'e'
  FFF575AE  7F8F              smovf
  FFF575B0  02                rts
