; ============================================================================
; Function: sub_FFF1D6DD
; Address:  0xFFF1D6DD - 0xFFF1D708 (size=43 bytes, chunks=1)
; Callers (35):
;   <- 0xFFF07A55 (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF07B8A (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07CEF (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07D5E (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07E44 (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF07F7A (sub_FFF07F4C) [Code_Near_Call]
;   <- 0xFFF07FE4 (sub_FFF07FAC) [Code_Near_Call]
;   <- 0xFFF08209 (sub_FFF081E9) [Code_Near_Call]
;   <- 0xFFF08273 (sub_FFF08244) [Code_Near_Call]
;   <- 0xFFF08361 (sub_FFF0832A) [Code_Near_Call]
;   <- 0xFFF09215 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09B84 (sub_FFF09B4C) [Code_Near_Call]
;   <- 0xFFF09E43 (sub_FFF09E05) [Code_Near_Call]
;   <- 0xFFF09F1D (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF09FA5 (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF0A230 (sub_FFF0A1FA) [Code_Near_Call]
;   <- 0xFFF0A31B (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF0AE12 (sub_FFF0ADF0) [Code_Near_Call]
;   <- 0xFFF101E8 (sub_FFF101CE) [Code_Near_Call]
;   <- 0xFFF1EF26 (sub_FFF1EF1E) [Code_Near_Call]
;   <- 0xFFF1EFB9 (sub_FFF1EFB1) [Code_Near_Call]
;   <- 0xFFF1F2AB (sub_FFF1F2A9) [Code_Near_Call]
;   <- 0xFFF1F3AB (sub_FFF1F3A9) [Code_Near_Call]
;   <- 0xFFF20D1E (sub_FFF20CDB) [Code_Near_Call]
;   <- 0xFFF20D6E (sub_FFF20DEC) [Code_Near_Call]
;   <- 0xFFF20E9A (sub_FFF20E9A) [Code_Near_Call]
;   <- 0xFFF2197E (sub_FFF21955) [Code_Near_Call]
;   <- 0xFFF2198F (sub_FFF21955) [Code_Near_Call]
;   <- 0xFFF22849 (sub_FFF2283B) [Code_Near_Call]
;   <- 0xFFF25928 (sub_FFF25903) [Code_Near_Call]
;   <- 0xFFF2617B (sub_FFF2616C) [Code_Near_Call]
;   <- 0xFFF276C4 (sub_FFF276C4) [Code_Near_Call]
;   <- 0xFFF2C279 (sub_FFF2C26A) [Code_Near_Call]
;   <- 0xFFF38CBE (sub_FFF38CAE) [Code_Near_Call]
;   <- 0xFFF3AFB9 (sub_FFF3AFB9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Jump]
; ============================================================================

sub_FFF1D6DD:
  ; XREF IN: 0xFFF07A55(Code_Near_Call), 0xFFF07B8A(Code_Near_Call), 0xFFF07CEF(Code_Near_Call), 0xFFF07D5E(Code_Near_Call), 0xFFF07E44(Code_Near_Call), 0xFFF07F7A(Code_Near_Call), 0xFFF07FE4(Code_Near_Call), 0xFFF08209(Code_Near_Call), ... (+27)
  FFF1D6DD  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF1D6E3  F457              btst    #7, [r5].b
  FFF1D6E5  2120              bne.b   loc_FFF1D705  ; XREF OUT: 0xFFF1D705:loc_FFF1D705
  FFF1D6E7  FB22ADD50000      mov.l   #byte_D5AD, r2  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF1D6ED  5823              movu.b  [r2], r3
  FFF1D6EF  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF1D6F5  EF45              mov.l   r4, r5
  FFF1D6F7  6103              cmp     #0, r3
  FFF1D6F9  14                beq.s   loc_FFF1D6FD  ; XREF OUT: 0xFFF1D6FD:loc_FFF1D6FD
  FFF1D6FA  714524            add     #24h, r4, r5 ; '$'
loc_FFF1D6FD:
  ; XREF IN: 0xFFF1D6F9(Code_Near_Jump)
  FFF1D6FD  B151              movu.b  4[r5], r1
  FFF1D6FF  64F1              and     #0Fh, r1
  FFF1D701  04780DFF          bra.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
loc_FFF1D705:
  ; XREF IN: 0xFFF1D6E5(Code_Near_Jump)
  FFF1D705  6601              mov.l   #0, r1
  FFF1D707  02                rts
