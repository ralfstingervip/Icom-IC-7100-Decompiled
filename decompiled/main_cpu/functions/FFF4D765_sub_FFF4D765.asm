; ============================================================================
; Function: sub_FFF4D765
; Address:  0xFFF4D765 - 0xFFF4D7AF (size=74 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF26200 (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF2A6ED (sub_FFF2A690) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF57629 (sub_FFF57629) [Code_Near_Call]
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF57599 (sub_FFF57599) [Code_Near_Call]
;   -> 0xFFF4F9E4 (sub_FFF4F9E4) [Code_Near_Call]
; ============================================================================

sub_FFF4D765:
  ; XREF IN: 0xFFF26200(Code_Near_Call), 0xFFF2A6ED(Code_Near_Call)
  FFF4D765  6E67              pushm   r6-r7
  FFF4D767  EF16              mov.l   r1, r6
  FFF4D769  5B27              movu.b  r2, r7
  FFF4D76B  05C0D000          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF4D76F  6101              cmp     #0, r1
  FFF4D771  2129              bne.b   loc_FFF4D79A  ; XREF OUT: 0xFFF4D79A:loc_FFF4D79A
  FFF4D773  05B69E00          bsr.a   sub_FFF57629  ; XREF OUT: 0xFFF57629:sub_FFF57629
  FFF4D777  6101              cmp     #0, r1
  FFF4D779  212A              bne.b   loc_FFF4D7A3  ; XREF OUT: 0xFFF4D7A3:loc_FFF4D7A3
  FFF4D77B  058A9C00          bsr.a   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF4D77F  6131              cmp     #3, r1
  FFF4D781  2019              beq.b   loc_FFF4D79A  ; XREF OUT: 0xFFF4D79A:loc_FFF4D79A
  FFF4D783  6141              cmp     #4, r1
  FFF4D785  2015              beq.b   loc_FFF4D79A  ; XREF OUT: 0xFFF4D79A:loc_FFF4D79A
  FFF4D787  6151              cmp     #5, r1
  FFF4D789  2011              beq.b   loc_FFF4D79A  ; XREF OUT: 0xFFF4D79A:loc_FFF4D79A
  FFF4D78B  6161              cmp     #6, r1
  FFF4D78D  200D              beq.b   loc_FFF4D79A  ; XREF OUT: 0xFFF4D79A:loc_FFF4D79A
  FFF4D78F  EF61              mov.l   r6, r1
  FFF4D791  EF72              mov.l   r7, r2
  FFF4D793  05069E00          bsr.a   sub_FFF57599  ; XREF OUT: 0xFFF57599:sub_FFF57599
  FFF4D797  3F6702            rtsd    #8, r6-r7
loc_FFF4D79A:
  ; XREF IN: 0xFFF4D771(Code_Near_Jump), 0xFFF4D781(Code_Near_Jump), 0xFFF4D785(Code_Near_Jump), 0xFFF4D789(Code_Near_Jump), 0xFFF4D78D(Code_Near_Jump)
  FFF4D79A  EF61              mov.l   r6, r1
  FFF4D79C  05482200          bsr.a   sub_FFF4F9E4  ; XREF OUT: 0xFFF4F9E4:sub_FFF4F9E4
  FFF4D7A0  3F6702            rtsd    #8, r6-r7
loc_FFF4D7A3:
  ; XREF IN: 0xFFF4D779(Code_Near_Jump)
  FFF4D7A3  EF73              mov.l   r7, r3
  FFF4D7A5  EF61              mov.l   r6, r1
  FFF4D7A7  754220            mov.l   #20h, r2 ; ' '
  FFF4D7AA  7F88              sstr.b
  FFF4D7AC  3F6702            rtsd    #8, r6-r7
