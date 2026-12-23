; ============================================================================
; Function: sub_FFF198C6
; Address:  0xFFF198C6 - 0xFFF19934 (size=110 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BC55 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF199C4 (sub_FFF199C4) [Code_Near_Call]
; ============================================================================

sub_FFF198C6:
  ; XREF IN: 0xFFF1BC55(Code_Near_Call)
  FFF198C6  6644              mov.l   #4, r4
  FFF198C8  FB523FAA0000      mov.l   #byte_AA3F, r5  ; XREF OUT: 0x0000AA3F:byte_AA3F
  FFF198CE  6603              mov.l   #0, r3
loc_FFF198D0:
  ; XREF IN: 0xFFF198D5(Code_Near_Jump)
  FFF198D0  FD2053            mov.b   r3, [r5+]
  FFF198D3  6014              sub     #1, r4
  FFF198D5  21FB              bne.b   loc_FFF198D0  ; XREF OUT: 0xFFF198D0:loc_FFF198D0
  FFF198D7  FB5247AA0000      mov.l   #byte_AA47, r5  ; XREF OUT: 0x0000AA47:byte_AA47
  FFF198DD  D353              mov.w   r3, [r5]
  FFF198DF  6605              mov.l   #0, r5
  FFF198E1  FB4243AA0000      mov.l   #byte_AA43, r4  ; XREF OUT: 0x0000AA43:byte_AA43
  FFF198E7  C345              mov.b   r5, [r4]
  FFF198E9  FB4244AA0000      mov.l   #byte_AA44, r4  ; XREF OUT: 0x0000AA44:byte_AA44
  FFF198EF  C345              mov.b   r5, [r4]
  FFF198F1  FB5E008108        mov.l   #byte_88100, r5  ; XREF OUT: 0x00088100:byte_88100
  FFF198F6  3CD029            mov.b   #29h, 10h[r5] ; ')'
  FFF198F9  845B              mov.b   r3, 11h[r5]
  FFF198FB  3CD208            mov.b   #8, 12h[r5]
  FFF198FE  F15801            bclr    #0, 1[r5].b
  FFF19901  39C300            bsr.w   sub_FFF199C4  ; XREF OUT: 0xFFF199C4:sub_FFF199C4
  FFF19904  FB5245AA0000      mov.l   #byte_AA45, r5  ; XREF OUT: 0x0000AA45:byte_AA45
  FFF1990A  F057              bset    #7, [r5].b
  FFF1990C  F056              bset    #6, [r5].b
  FFF1990E  F05D              bclr    #5, [r5].b
  FFF19910  FB4246AA0000      mov.l   #byte_AA46, r4  ; XREF OUT: 0x0000AA46:byte_AA46
  FFF19916  F84400            mov.b   #0, [r4]
  FFF19919  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF1991E  F13868            bclr    #0, 68h[r3].b
  FFF19921  5A344C03          movu.b  34Ch[r3], r4
  FFF19925  7624F800          and     #0F8h, r4
  FFF19929  6534              or      #3, r4
  FFF1992B  CB344C03          mov.b   r4, 34Ch[r3]
  FFF1992F  F2380D02          bclr    #0, 20Dh[r3].b
  FFF19933  02                rts
