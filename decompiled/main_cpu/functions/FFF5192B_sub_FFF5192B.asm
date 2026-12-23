; ============================================================================
; Function: sub_FFF5192B
; Address:  0xFFF5192B - 0xFFF51988 (size=93 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF509B8 (sub_FFF509AB) [Code_Near_Call]
;   <- 0xFFF50DB1 (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF50E68 (sub_FFF50E1C) [Code_Near_Call]
;   <- 0xFFF51A51 (sub_FFF51A23) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4D0F5 (sub_FFF4D0F5) [Code_Near_Call]
;   -> 0xFFF4D22C (sub_FFF4D22C) [Code_Near_Call]
; ============================================================================

sub_FFF5192B:
  ; XREF IN: 0xFFF509B8(Code_Near_Call), 0xFFF50DB1(Code_Near_Call), 0xFFF50E68(Code_Near_Call), 0xFFF51A51(Code_Near_Call)
  FFF5192B  6E6A              pushm   r6-r10
  FFF5192D  EF19              mov.l   r1, r9
  FFF5192F  6606              mov.l   #0, r6
  FFF51931  5B2A              movu.b  r2, r10
loc_FFF51933:
  ; XREF IN: 0xFFF51983(Code_Near_Jump)
  FFF51933  6607              mov.l   #0, r7
  FFF51935  6608              mov.l   #0, r8
loc_FFF51937:
  ; XREF IN: 0xFFF5197D(Code_Near_Jump)
  FFF51937  5B66              movu.b  r6, r6
  FFF51939  755619            cmp     #19h, r6
  FFF5193C  230A              bltu.b  loc_FFF51946  ; XREF OUT: 0xFFF51946:loc_FFF51946
  FFF5193E  7545FF            mov.l   #-1, r5
  FFF51941  FE1795            mov.w   r5, [r7, r9]
  FFF51944  2E2F              bra.b   loc_FFF51973  ; XREF OUT: 0xFFF51973:loc_FFF51973
loc_FFF51946:
  ; XREF IN: 0xFFF5193C(Code_Near_Jump)
  FFF51946  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF5194C  5945EC            movu.b  0ECh[r4], r5
  FFF5194F  6115              cmp     #1, r5
  FFF51951  210C              bne.b   loc_FFF5195D  ; XREF OUT: 0xFFF5195D:loc_FFF5195D
  FFF51953  6602              mov.l   #0, r2
  FFF51955  EF61              mov.l   r6, r1
  FFF51957  059EB7FF          bsr.a   sub_FFF4D0F5  ; XREF OUT: 0xFFF4D0F5:sub_FFF4D0F5
  FFF5195B  2E0F              bra.b   loc_FFF5196A  ; XREF OUT: 0xFFF5196A:loc_FFF5196A
loc_FFF5195D:
  ; XREF IN: 0xFFF51951(Code_Near_Jump)
  FFF5195D  6125              cmp     #2, r5
  FFF5195F  15                beq.s   loc_FFF51964  ; XREF OUT: 0xFFF51964:loc_FFF51964
  FFF51960  6135              cmp     #3, r5
  FFF51962  210E              bne.b   loc_FFF51970  ; XREF OUT: 0xFFF51970:loc_FFF51970
loc_FFF51964:
  ; XREF IN: 0xFFF5195F(Code_Near_Jump)
  FFF51964  EF61              mov.l   r6, r1
  FFF51966  05C6B8FF          bsr.a   sub_FFF4D22C  ; XREF OUT: 0xFFF4D22C:sub_FFF4D22C
loc_FFF5196A:
  ; XREF IN: 0xFFF5195B(Code_Near_Jump)
  FFF5196A  7701FFFF00        cmp     #0FFFFh, r1
  FFF5196F  12                beq.s   loc_FFF51979  ; XREF OUT: 0xFFF51979:loc_FFF51979
loc_FFF51970:
  ; XREF IN: 0xFFF51962(Code_Near_Jump)
  FFF51970  FE1796            mov.w   r6, [r7, r9]
loc_FFF51973:
  ; XREF IN: 0xFFF51944(Code_Near_Jump)
  FFF51973  6217              add     #1, r7
  FFF51975  5B77              movu.b  r7, r7
  FFF51977  EF78              mov.l   r7, r8
loc_FFF51979:
  ; XREF IN: 0xFFF5196F(Code_Near_Jump)
  FFF51979  6216              add     #1, r6
  FFF5197B  6148              cmp     #4, r8
  FFF5197D  29BA              blt.b   loc_FFF51937  ; XREF OUT: 0xFFF51937:loc_FFF51937
  FFF5197F  5B66              movu.b  r6, r6
  FFF51981  47A6              cmp     r10, r6
  FFF51983  2BB0              ble.b   loc_FFF51933  ; XREF OUT: 0xFFF51933:loc_FFF51933
  FFF51985  3F6A05            rtsd    #14h, r6-r10
