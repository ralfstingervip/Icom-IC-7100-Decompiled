; ============================================================================
; Function: sub_FFF4CB2B
; Address:  0xFFF4CB2B - 0xFFF4CB5E (size=51 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF1F508 (sub_FFF1F4C7) [Code_Near_Call]
;   <- 0xFFF1F596 (sub_FFF1F4C7) [Code_Near_Call]
;   <- 0xFFF2025C (sub_FFF20231) [Code_Near_Call]
;   <- 0xFFF20298 (sub_FFF2026D) [Code_Near_Call]
;   <- 0xFFF202E1 (sub_FFF202A9) [Code_Near_Call]
;   <- 0xFFF20312 (sub_FFF202A9) [Code_Near_Call]
;   <- 0xFFF20394 (sub_FFF20337) [Code_Near_Call]
;   <- 0xFFF203C5 (sub_FFF20337) [Code_Near_Call]
;   <- 0xFFF21BAD (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF34743 (sub_FFF3470C) [Code_Near_Call]
;   <- 0xFFF39DB4 (sub_FFF39D9D) [Code_Near_Call]
;   <- 0xFFF4B865 (sub_FFF380FB) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF571AF (sub_FFF571AF) [Code_Near_Call]
;   -> 0xFFF571BA (sub_FFF571BA) [Code_Near_Call]
;   -> 0xFFF3D9D0 (sub_FFF3D9D0) [Code_Near_Call]
;   -> 0xFFF287BA (sub_FFF287BA) [Code_Near_Call]
;   -> 0xFFF4DAC9 (sub_FFF4DAC9) [Code_Near_Call]
; ============================================================================

sub_FFF4CB2B:
  ; XREF IN: 0xFFF1F508(Code_Near_Call), 0xFFF1F596(Code_Near_Call), 0xFFF2025C(Code_Near_Call), 0xFFF20298(Code_Near_Call), 0xFFF202E1(Code_Near_Call), 0xFFF20312(Code_Near_Call), 0xFFF20394(Code_Near_Call), 0xFFF203C5(Code_Near_Call), ... (+4)
  FFF4CB2B  7EA6              push.l  r6
  FFF4CB2D  EF16              mov.l   r1, r6
  FFF4CB2F  0580A600          bsr.a   sub_FFF571AF  ; XREF OUT: 0xFFF571AF:sub_FFF571AF
  FFF4CB33  5B65              movu.b  r6, r5
  FFF4CB35  4751              cmp     r5, r1
  FFF4CB37  11                beq.s   loc_FFF4CB40  ; XREF OUT: 0xFFF4CB40:loc_FFF4CB40
  FFF4CB38  0582A600          bsr.a   sub_FFF571BA  ; XREF OUT: 0xFFF571BA:sub_FFF571BA
  FFF4CB3C  05940EFF          bsr.a   sub_FFF3D9D0  ; XREF OUT: 0xFFF3D9D0:sub_FFF3D9D0
loc_FFF4CB40:
  ; XREF IN: 0xFFF4CB37(Code_Near_Jump)
  FFF4CB40  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4CB46  B959              movu.w  0Ah[r5], r1
  FFF4CB48  0572BCFD          bsr.a   sub_FFF287BA  ; XREF OUT: 0xFFF287BA:sub_FFF287BA
  FFF4CB4C  6602              mov.l   #0, r2
  FFF4CB4E  6611              mov.l   #1, r1
  FFF4CB50  39790F            bsr.w   sub_FFF4DAC9  ; XREF OUT: 0xFFF4DAC9:sub_FFF4DAC9
  FFF4CB53  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4CB59  F054              bset    #4, [r5].b
  FFF4CB5B  3F6601            rtsd    #4, r6-r6
