; ============================================================================
; Function: sub_FFF585DE
; Address:  0xFFF585DE - 0xFFF58610 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF58C43 (sub_FFF58C34) [Code_Near_Call]
; ============================================================================

sub_FFF585DE:
  ; XREF IN: 0xFFF58C43(Code_Near_Call)
  FFF585DE  6E67              pushm   r6-r7
  FFF585E0  EF27              mov.l   r2, r7
  FFF585E2  EF16              mov.l   r1, r6
  FFF585E4  FB1221F70000      mov.l   #byte_F721, r1  ; XREF OUT: 0x0000F721:byte_F721
  FFF585EA  6673              mov.l   #7, r3
  FFF585EC  7542FF            mov.l   #-1, r2
  FFF585EF  7F88              sstr.b
  FFF585F1  6605              mov.l   #0, r5
  FFF585F3  FB4228F70000      mov.l   #byte_F728, r4  ; XREF OUT: 0x0000F728:byte_F728
  FFF585F9  D345              mov.w   r5, [r4]
  FFF585FB  80C5              mov.b   r5, 2[r4]
  FFF585FD  FB5280120000      mov.l   #byte_1280, r5  ; XREF OUT: 0x00001280:byte_1280
  FFF58603  E356              mov.l   r6, [r5]
  FFF58605  FB5284120000      mov.l   #byte_1284, r5  ; XREF OUT: 0x00001284:byte_1284
  FFF5860B  E357              mov.l   r7, [r5]
  FFF5860D  3F6702            rtsd    #8, r6-r7
