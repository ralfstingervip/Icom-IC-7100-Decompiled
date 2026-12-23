; ============================================================================
; Function: sub_FFF57A31
; Address:  0xFFF57A31 - 0xFFF57A58 (size=39 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF58482 (sub_FFF5842A) [Code_Near_Call]
;   <- 0xFFF65C21 (sub_FFF65B7E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF57A58 (sub_FFF57A58) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF57A31:
  ; XREF IN: 0xFFF58482(Code_Near_Call), 0xFFF65C21(Code_Near_Call)
  FFF57A31  6E68              pushm   r6-r8
  FFF57A33  EF28              mov.l   r2, r8
  FFF57A35  EF17              mov.l   r1, r7
  FFF57A37  B1AA              movu.b  7[r2], r2
  FFF57A39  B199              movu.b  7[r1], r1
  FFF57A3B  6606              mov.l   #0, r6
  FFF57A3D  391B00            bsr.w   sub_FFF57A58  ; XREF OUT: 0xFFF57A58:sub_FFF57A58
  FFF57A40  6101              cmp     #0, r1
  FFF57A42  2011              beq.b   loc_FFF57A53  ; XREF OUT: 0xFFF57A53:loc_FFF57A53
  FFF57A44  6673              mov.l   #7, r3
  FFF57A46  EF71              mov.l   r7, r1
  FFF57A48  EF82              mov.l   r8, r2
  FFF57A4A  05B13B02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF57A4E  6101              cmp     #0, r1
  FFF57A50  1B                bne.s   loc_FFF57A53  ; XREF OUT: 0xFFF57A53:loc_FFF57A53
  FFF57A51  6616              mov.l   #1, r6
loc_FFF57A53:
  ; XREF IN: 0xFFF57A42(Code_Near_Jump), 0xFFF57A50(Code_Near_Jump)
  FFF57A53  EF61              mov.l   r6, r1
  FFF57A55  3F6803            rtsd    #0Ch, r6-r8
