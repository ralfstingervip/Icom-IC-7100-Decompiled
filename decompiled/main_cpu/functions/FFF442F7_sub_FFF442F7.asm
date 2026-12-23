; ============================================================================
; Function: sub_FFF442F7
; Address:  0xFFF442F7 - 0xFFF44327 (size=48 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF44022 (sub_FFF43FC3) [Code_Near_Call]
;   <- 0xFFF4402E (sub_FFF43FC3) [Code_Near_Call]
;   <- 0xFFF4403A (sub_FFF43FC3) [Code_Near_Call]
;   <- 0xFFF480A7 (sub_FFF48087) [Code_Near_Call]
; ============================================================================

sub_FFF442F7:
  ; XREF IN: 0xFFF44022(Code_Near_Call), 0xFFF4402E(Code_Near_Call), 0xFFF4403A(Code_Near_Call), 0xFFF480A7(Code_Near_Call)
  FFF442F7  6603              mov.l   #0, r3
  FFF442F9  EF34              mov.l   r3, r4
  FFF442FB  5B22              movu.b  r2, r2
  FFF442FD  2E23              bra.b   loc_FFF44320  ; XREF OUT: 0xFFF44320:loc_FFF44320
loc_FFF442FF:
  ; XREF IN: 0xFFF44322(Code_Near_Jump)
  FFF442FF  FD3815            movu.b  [r1+], r5
  FFF44302  755520            cmp     #20h, r5 ; ' '
  FFF44305  2019              beq.b   loc_FFF4431E  ; XREF OUT: 0xFFF4431E:loc_FFF4431E
  FFF44307  75552F            cmp     #2Fh, r5 ; '/'
  FFF4430A  2907              blt.b   loc_FFF44311  ; XREF OUT: 0xFFF44311:loc_FFF44311
  FFF4430C  755539            cmp     #39h, r5 ; '9'
  FFF4430F  2B0F              ble.b   loc_FFF4431E  ; XREF OUT: 0xFFF4431E:loc_FFF4431E
loc_FFF44311:
  ; XREF IN: 0xFFF4430A(Code_Near_Jump)
  FFF44311  755541            cmp     #41h, r5 ; 'A'
  FFF44314  2907              blt.b   loc_FFF4431B  ; XREF OUT: 0xFFF4431B:loc_FFF4431B
  FFF44316  75555A            cmp     #5Ah, r5 ; 'Z'
  FFF44319  2B05              ble.b   loc_FFF4431E  ; XREF OUT: 0xFFF4431E:loc_FFF4431E
loc_FFF4431B:
  ; XREF IN: 0xFFF44314(Code_Near_Jump)
  FFF4431B  6613              mov.l   #1, r3
  FFF4431D  0F                bra.s   loc_FFF44324  ; XREF OUT: 0xFFF44324:loc_FFF44324
loc_FFF4431E:
  ; XREF IN: 0xFFF44305(Code_Near_Jump), 0xFFF4430F(Code_Near_Jump), 0xFFF44319(Code_Near_Jump)
  FFF4431E  6214              add     #1, r4
loc_FFF44320:
  ; XREF IN: 0xFFF442FD(Code_Near_Jump)
  FFF44320  4724              cmp     r2, r4
  FFF44322  29DD              blt.b   loc_FFF442FF  ; XREF OUT: 0xFFF442FF:loc_FFF442FF
loc_FFF44324:
  ; XREF IN: 0xFFF4431D(Code_Near_Jump)
  FFF44324  EF31              mov.l   r3, r1
  FFF44326  02                rts
