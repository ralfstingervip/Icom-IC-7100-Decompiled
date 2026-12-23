; ============================================================================
; Function: sub_FFF5AB36
; Address:  0xFFF5AB36 - 0xFFF5AB8E (size=88 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5ABFC (sub_FFF5ABCC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF5AB36:
  ; XREF IN: 0xFFF5ABFC(Code_Near_Call)
  FFF5AB36  6E6B              pushm   r6-r11
  FFF5AB38  5B22              movu.b  r2, r2
  FFF5AB3A  EF1B              mov.l   r1, r11
  FFF5AB3C  FBA2F6FB0000      mov.l   #byte_FBF6, r10  ; XREF OUT: 0x0000FBF6:byte_FBF6
  FFF5AB42  FB9248D00000      mov.l   #byte_D048, r9  ; XREF OUT: 0x0000D048:byte_D048
  FFF5AB48  FB82F7FB0000      mov.l   #byte_FBF7, r8  ; XREF OUT: 0x0000FBF7:byte_FBF7
  FFF5AB4E  6102              cmp     #0, r2
  FFF5AB50  2114              bne.b   loc_FFF5AB64  ; XREF OUT: 0xFFF5AB64:loc_FFF5AB64
  FFF5AB52  FBA2A3FB0000      mov.l   #byte_FBA3, r10  ; XREF OUT: 0x0000FBA3:byte_FBA3
  FFF5AB58  FB923ED00000      mov.l   #byte_D03E, r9  ; XREF OUT: 0x0000D03E:byte_D03E
  FFF5AB5E  FB82A4FB0000      mov.l   #byte_FBA4, r8  ; XREF OUT: 0x0000FBA4:byte_FBA4
loc_FFF5AB64:
  ; XREF IN: 0xFFF5AB50(Code_Near_Jump)
  FFF5AB64  7547FF            mov.l   #-1, r7
  FFF5AB67  6606              mov.l   #0, r6
  FFF5AB69  2E1A              bra.b   loc_FFF5AB83  ; XREF OUT: 0xFFF5AB83:loc_FFF5AB83
loc_FFF5AB6B:
  ; XREF IN: 0xFFF5AB87(Code_Near_Jump)
  FFF5AB6B  FEC695            movu.b  [r6, r9], r5
  FFF5AB6E  6683              mov.l   #8, r3
  FFF5AB70  FDC351            shll    #3, r5, r1
  FFF5AB73  4B81              add     r8, r1
  FFF5AB75  EFB2              mov.l   r11, r2
  FFF5AB77  05840A02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5AB7B  6101              cmp     #0, r1
  FFF5AB7D  1C                bne.s   loc_FFF5AB81  ; XREF OUT: 0xFFF5AB81:loc_FFF5AB81
  FFF5AB7E  EF67              mov.l   r6, r7
  FFF5AB80  09                bra.s   loc_FFF5AB89  ; XREF OUT: 0xFFF5AB89:loc_FFF5AB89
loc_FFF5AB81:
  ; XREF IN: 0xFFF5AB7D(Code_Near_Jump)
  FFF5AB81  6216              add     #1, r6
loc_FFF5AB83:
  ; XREF IN: 0xFFF5AB69(Code_Near_Jump)
  FFF5AB83  5B66              movu.b  r6, r6
  FFF5AB85  44A6              cmp     [r10], r6
  FFF5AB87  29E4              blt.b   loc_FFF5AB6B  ; XREF OUT: 0xFFF5AB6B:loc_FFF5AB6B
loc_FFF5AB89:
  ; XREF IN: 0xFFF5AB80(Code_Near_Jump)
  FFF5AB89  5B71              movu.b  r7, r1
  FFF5AB8B  3F6B06            rtsd    #18h, r6-r11
