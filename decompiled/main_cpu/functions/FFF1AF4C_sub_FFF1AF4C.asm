; ============================================================================
; Function: sub_FFF1AF4C
; Address:  0xFFF1AF4C - 0xFFF1AF5E (size=18 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF5D1B0 (sub_FFF5D17C) [Code_Near_Call]
;   <- 0xFFF5DDF0 (sub_FFF5DD10) [Code_Near_Call]
;   <- 0xFFF5F4AC (sub_FFF5F3E3) [Code_Near_Call]
;   <- 0xFFF5FF63 (sub_FFF5FF4D) [Code_Near_Call]
;   <- 0xFFF60668 (sub_FFF60606) [Code_Near_Call]
;   <- 0xFFF6BA6D (sub_FFF6BA60) [Code_Near_Call]
;   <- 0xFFF6BA75 (sub_FFF6BA60) [Code_Near_Call]
;   <- 0xFFF74314 (sub_FFF7420A) [Code_Near_Call]
; ============================================================================

sub_FFF1AF4C:
  ; XREF IN: 0xFFF5D1B0(Code_Near_Call), 0xFFF5DDF0(Code_Near_Call), 0xFFF5F4AC(Code_Near_Call), 0xFFF5FF63(Code_Near_Call), 0xFFF60668(Code_Near_Call), 0xFFF6BA6D(Code_Near_Call), 0xFFF6BA75(Code_Near_Call), 0xFFF74314(Code_Near_Call)
  FFF1AF4C  5B14              movu.b  r1, r4
  FFF1AF4E  755461            cmp     #61h, r4 ; 'a'
  FFF1AF51  290A              blt.b   loc_FFF1AF5B  ; XREF OUT: 0xFFF1AF5B:loc_FFF1AF5B
  FFF1AF53  75547A            cmp     #7Ah, r4 ; 'z'
  FFF1AF56  2A05              bgt.b   loc_FFF1AF5B  ; XREF OUT: 0xFFF1AF5B:loc_FFF1AF5B
  FFF1AF58  7144E0            add     #-20h, r4, r4
loc_FFF1AF5B:
  ; XREF IN: 0xFFF1AF51(Code_Near_Jump), 0xFFF1AF56(Code_Near_Jump)
  FFF1AF5B  5B41              movu.b  r4, r1
  FFF1AF5D  02                rts
