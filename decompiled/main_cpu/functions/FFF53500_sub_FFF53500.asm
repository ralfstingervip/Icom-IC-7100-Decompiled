; ============================================================================
; Function: sub_FFF53500
; Address:  0xFFF53500 - 0xFFF53526 (size=38 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF53056 (sub_FFF53046) [Code_Near_Call]
;   <- 0xFFF5327B (sub_FFF53238) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF53526 (sub_FFF53526) [Code_Near_Call]
; ============================================================================

sub_FFF53500:
  ; XREF IN: 0xFFF53056(Code_Near_Call), 0xFFF5327B(Code_Near_Call)
  FFF53500  6E68              pushm   r6-r8
  FFF53502  6606              mov.l   #0, r6
  FFF53504  EF67              mov.l   r6, r7
  FFF53506  5B18              movu.b  r1, r8
  FFF53508  2E0E              bra.b   loc_FFF53516  ; XREF OUT: 0xFFF53516:loc_FFF53516
loc_FFF5350A:
  ; XREF IN: 0xFFF53518(Code_Near_Jump)
  FFF5350A  EF71              mov.l   r7, r1
  FFF5350C  391A00            bsr.w   sub_FFF53526  ; XREF OUT: 0xFFF53526:sub_FFF53526
  FFF5350F  6101              cmp     #0, r1
  FFF53511  1B                bne.s   loc_FFF53514  ; XREF OUT: 0xFFF53514:loc_FFF53514
  FFF53512  6216              add     #1, r6
loc_FFF53514:
  ; XREF IN: 0xFFF53511(Code_Near_Jump)
  FFF53514  6217              add     #1, r7
loc_FFF53516:
  ; XREF IN: 0xFFF53508(Code_Near_Jump)
  FFF53516  4787              cmp     r8, r7
  FFF53518  29F2              blt.b   loc_FFF5350A  ; XREF OUT: 0xFFF5350A:loc_FFF5350A
  FFF5351A  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF53520  C75687            mov.b   r6, 87h[r5]
  FFF53523  3F6803            rtsd    #0Ch, r6-r8
