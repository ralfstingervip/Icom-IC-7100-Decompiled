; ============================================================================
; Function: sub_FFF596E2
; Address:  0xFFF596E2 - 0xFFF59733 (size=81 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF58752 (sub_FFF5872F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF596E2:
  ; XREF IN: 0xFFF58752(Code_Near_Call)
  FFF596E2  6E68              pushm   r6-r8
  FFF596E4  5F11              movu.w  r1, r1
  FFF596E6  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF596EC  6C11              shll    #1, r1
  FFF596EE  4B14              add     r1, r4
  FFF596F0  B84E              movu.w  2[r4], r6
  FFF596F2  EF28              mov.l   r2, r8
  FFF596F4  EF62              mov.l   r6, r2
  FFF596F6  FB1265640000      mov.l   #byte_6465, r1  ; XREF OUT: 0x00006465:byte_6465
  FFF596FC  058D13FC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF59700  6617              mov.l   #1, r7
  FFF59702  6101              cmp     #0, r1
  FFF59704  202A              beq.b   loc_FFF5972E  ; XREF OUT: 0xFFF5972E:loc_FFF5972E
  FFF59706  EF65              mov.l   r6, r5
  FFF59708  FB226E430000      mov.l   #byte_436E, r2  ; XREF OUT: 0x0000436E:byte_436E
  FFF5970E  6375              mul     #7, r5
  FFF59710  4B52              add     r5, r2
  FFF59712  598406            movu.b  6[r8], r4
  FFF59715  72220807          add     #708h, r2, r2
  FFF59719  FC352406          xor     6[r2], r4
  FFF5971D  7C74              btst    #7, r4
  FFF5971F  210F              bne.b   loc_FFF5972E  ; XREF OUT: 0xFFF5972E:loc_FFF5972E
  FFF59721  6663              mov.l   #6, r3
  FFF59723  EF81              mov.l   r8, r1
  FFF59725  05D61E02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF59729  6101              cmp     #0, r1
  FFF5972B  1B                bne.s   loc_FFF5972E  ; XREF OUT: 0xFFF5972E:loc_FFF5972E
  FFF5972C  6607              mov.l   #0, r7
loc_FFF5972E:
  ; XREF IN: 0xFFF59704(Code_Near_Jump), 0xFFF5971F(Code_Near_Jump), 0xFFF5972B(Code_Near_Jump)
  FFF5972E  EF71              mov.l   r7, r1
  FFF59730  3F6803            rtsd    #0Ch, r6-r8
