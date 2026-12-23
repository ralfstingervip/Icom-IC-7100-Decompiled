; ============================================================================
; Function: sub_FFF51614
; Address:  0xFFF51614 - 0xFFF51680 (size=108 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B9EA (sub_FFF3B9EA) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF2DCFC (sub_FFF2DCFC) [Code_Near_Call]
;   -> 0xFFF1565A (sub_FFF1565A) [Code_Near_Call]
; ============================================================================

sub_FFF51614:
  ; XREF IN: 0xFFF3B9EA(Code_Near_Jump)
  FFF51614  60C0              sub     #0Ch, sp
  FFF51616  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF5161C  ED452B            mov.l   0ACh[r4], r5
  FFF5161F  6105              cmp     #0, r5
  FFF51621  210D              bne.b   loc_FFF5162E  ; XREF OUT: 0xFFF5162E:loc_FFF5162E
  FFF51623  EF01              mov.l   sp, r1
  FFF51625  66A3              mov.l   #0Ah, r3
  FFF51627  754220            mov.l   #20h, r2 ; ' '
  FFF5162A  7F88              sstr.b
  FFF5162C  2E2A              bra.b   loc_FFF51656  ; XREF OUT: 0xFFF51656:loc_FFF51656
loc_FFF5162E:
  ; XREF IN: 0xFFF51621(Code_Near_Jump)
  FFF5162E  EF02              mov.l   sp, r2
  FFF51630  FB12700D0000      mov.l   #byte_D70, r1  ; XREF OUT: 0x00000D70:byte_D70
  FFF51636  6603              mov.l   #0, r3
  FFF51638  05C4C6FD          bsr.a   sub_FFF2DCFC  ; XREF OUT: 0xFFF2DCFC:sub_FFF2DCFC
  FFF5163C  5805              movu.b  0Ch+var_C[sp], r5
  FFF5163E  6105              cmp     #0, r5
  FFF51640  2116              bne.b   loc_FFF51656  ; XREF OUT: 0xFFF51656:loc_FFF51656
  FFF51642  F80420            mov.b   #20h, 0Ch+var_C[sp] ; ' '
  FFF51645  B00D              movu.b  0Ch+var_B[sp], r5
  FFF51647  6105              cmp     #0, r5
  FFF51649  210D              bne.b   loc_FFF51656  ; XREF OUT: 0xFFF51656:loc_FFF51656
  FFF5164B  3C0120            mov.b   #20h, 0Ch+var_B[sp] ; ' '
  FFF5164E  B085              movu.b  0Ch+var_A[sp], r5
  FFF51650  6105              cmp     #0, r5
  FFF51652  1C                bne.s   loc_FFF51656  ; XREF OUT: 0xFFF51656:loc_FFF51656
  FFF51653  3C0220            mov.b   #20h, 0Ch+var_A[sp] ; ' '
loc_FFF51656:
  ; XREF IN: 0xFFF5162C(Code_Near_Jump), 0xFFF51640(Code_Near_Jump), 0xFFF51649(Code_Near_Jump), 0xFFF51652(Code_Near_Jump)
  FFF51656  6040              sub     #4, sp
  FFF51658  FB529015F5FF      mov.l   #sub_FFF51590, r5  ; XREF OUT: 0xFFF51590:sub_FFF51590
  FFF5165E  F80400            mov.b   #0, 10h+var_10[sp]
  FFF51661  7EA5              push.l  r5
  FFF51663  FB524E15F5FF      mov.l   #sub_FFF5154E, r5  ; XREF OUT: 0xFFF5154E:sub_FFF5154E
  FFF51669  7EA5              push.l  r5
  FFF5166B  6040              sub     #4, sp
  FFF5166D  6604              mov.l   #0, r4
  FFF5166F  F809030A          mov.w   #0A03h, 1Ch+var_1C[sp]
  FFF51673  710310            add     #1Ch+var_C, sp, r3
  FFF51676  EF42              mov.l   r4, r2
  FFF51678  6681              mov.l   #8, r1
  FFF5167A  05E03FFC          bsr.a   sub_FFF1565A  ; XREF OUT: 0xFFF1565A:sub_FFF1565A
  FFF5167E  6707              rtsd    #7
