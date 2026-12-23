; ============================================================================
; Function: sub_FFF1AF11
; Address:  0xFFF1AF11 - 0xFFF1AF4C (size=59 bytes, chunks=1)
; Callers (39):
;   <- 0xFFF4894D (sub_FFF48938) [Code_Near_Call]
;   <- 0xFFF4895C (sub_FFF48938) [Code_Near_Call]
;   <- 0xFFF4896A (sub_FFF48938) [Code_Near_Call]
;   <- 0xFFF48978 (sub_FFF48938) [Code_Near_Call]
;   <- 0xFFF48987 (sub_FFF48938) [Code_Near_Call]
;   <- 0xFFF48ABB (sub_FFF48A73) [Code_Near_Call]
;   <- 0xFFF49D09 (sub_FFF49CD3) [Code_Near_Call]
;   <- 0xFFF49D15 (sub_FFF49CD3) [Code_Near_Call]
;   <- 0xFFF49D21 (sub_FFF49CD3) [Code_Near_Call]
;   <- 0xFFF49D47 (sub_FFF49CD3) [Code_Near_Call]
;   <- 0xFFF49D53 (sub_FFF49CD3) [Code_Near_Call]
;   <- 0xFFF49D5F (sub_FFF49CD3) [Code_Near_Call]
;   <- 0xFFF49F47 (sub_FFF49F0F) [Code_Near_Call]
;   <- 0xFFF49F78 (sub_FFF49F0F) [Code_Near_Call]
;   <- 0xFFF4AAED (sub_FFF4AA7D) [Code_Near_Call]
;   <- 0xFFF4AAF9 (sub_FFF4AA7D) [Code_Near_Call]
;   <- 0xFFF4AB05 (sub_FFF4AA7D) [Code_Near_Call]
;   <- 0xFFF4AB92 (sub_FFF4AB39) [Code_Near_Call]
;   <- 0xFFF4AB9E (sub_FFF4AB39) [Code_Near_Call]
;   <- 0xFFF4ABAA (sub_FFF4AB39) [Code_Near_Call]
;   <- 0xFFF5D9DE (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5D9F6 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DA02 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DA0E (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DA1A (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DA26 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5F4CF (sub_FFF5F3E3) [Code_Near_Call]
;   <- 0xFFF6052C (sub_FFF604CE) [Code_Near_Call]
;   <- 0xFFF60542 (sub_FFF604CE) [Code_Near_Call]
;   <- 0xFFF6054E (sub_FFF604CE) [Code_Near_Call]
;   <- 0xFFF60559 (sub_FFF604CE) [Code_Near_Call]
;   <- 0xFFF60565 (sub_FFF604CE) [Code_Near_Call]
;   <- 0xFFF60571 (sub_FFF604CE) [Code_Near_Call]
;   <- 0xFFF6E06E (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E086 (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E092 (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E09E (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E0AA (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E0B6 (sub_FFF6E395) [Code_Near_Call]
; ============================================================================

sub_FFF1AF11:
  ; XREF IN: 0xFFF4894D(Code_Near_Call), 0xFFF4895C(Code_Near_Call), 0xFFF4896A(Code_Near_Call), 0xFFF48978(Code_Near_Call), 0xFFF48987(Code_Near_Call), 0xFFF48ABB(Code_Near_Call), 0xFFF49D09(Code_Near_Call), 0xFFF49D15(Code_Near_Call), ... (+31)
  FFF1AF11  7EA6              push.l  r6
  FFF1AF13  660F              mov.l   #0, r15
  FFF1AF15  EF36              mov.l   r3, r6
  FFF1AF17  EFF3              mov.l   r15, r3
loc_FFF1AF19:
  ; XREF IN: 0xFFF1AF42(Code_Near_Jump)
  FFF1AF19  5B33              movu.b  r3, r3
  FFF1AF1B  4763              cmp     r6, r3
  FFF1AF1D  202A              beq.b   loc_FFF1AF47  ; XREF OUT: 0xFFF1AF47:loc_FFF1AF47
  FFF1AF1F  FD3824            movu.b  [r2+], r4
  FFF1AF22  755430            cmp     #30h, r4 ; '0'
  FFF1AF25  291F              blt.b   loc_FFF1AF44  ; XREF OUT: 0xFFF1AF44:loc_FFF1AF44
  FFF1AF27  755439            cmp     #39h, r4 ; '9'
  FFF1AF2A  2A1A              bgt.b   loc_FFF1AF44  ; XREF OUT: 0xFFF1AF44:loc_FFF1AF44
  FFF1AF2C  7144D0            add     #-30h, r4, r4
  FFF1AF2F  7C03              btst    #0, r3
  FFF1AF31  18                bne.s   loc_FFF1AF39  ; XREF OUT: 0xFFF1AF39:loc_FFF1AF39
  FFF1AF32  EF45              mov.l   r4, r5
  FFF1AF34  63A5              mul     #0Ah, r5
  FFF1AF36  C315              mov.b   r5, [r1]
  FFF1AF38  08                bra.s   loc_FFF1AF40  ; XREF OUT: 0xFFF1AF40:loc_FFF1AF40
loc_FFF1AF39:
  ; XREF IN: 0xFFF1AF31(Code_Near_Jump)
  FFF1AF39  5815              movu.b  [r1], r5
  FFF1AF3B  4B45              add     r4, r5
  FFF1AF3D  FD2015            mov.b   r5, [r1+]
loc_FFF1AF40:
  ; XREF IN: 0xFFF1AF38(Code_Near_Jump)
  FFF1AF40  6213              add     #1, r3
  FFF1AF42  2ED7              bra.b   loc_FFF1AF19  ; XREF OUT: 0xFFF1AF19:loc_FFF1AF19
loc_FFF1AF44:
  ; XREF IN: 0xFFF1AF25(Code_Near_Jump), 0xFFF1AF2A(Code_Near_Jump)
  FFF1AF44  FBF6FF            mov.l   #-1, r15
loc_FFF1AF47:
  ; XREF IN: 0xFFF1AF1D(Code_Near_Jump)
  FFF1AF47  EFF1              mov.l   r15, r1
  FFF1AF49  3F6601            rtsd    #4, r6-r6
