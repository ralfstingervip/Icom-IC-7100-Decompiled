; ============================================================================
; Function: sub_FFF36708
; Address:  0xFFF36708 - 0xFFF36740 (size=56 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0B011 (sub_FFF0AFFB) [Code_Near_Call]
;   <- 0xFFF25B64 (sub_FFF25B4E) [Code_Near_Call]
;   <- 0xFFF3677B (sub_FFF36740) [Code_Near_Call]
; ============================================================================

sub_FFF36708:
  ; XREF IN: 0xFFF0B011(Code_Near_Call), 0xFFF25B64(Code_Near_Call), 0xFFF3677B(Code_Near_Call)
  FFF36708  5B14              movu.b  r1, r4
  FFF3670A  F50504            btst    #5, arg_0[sp].b
  FFF3670D  200D              beq.b   loc_FFF3671A  ; XREF OUT: 0xFFF3671A:loc_FFF3671A
  FFF3670F  6671              mov.l   #7, r1
  FFF36711  755416            cmp     #16h, r4
  FFF36714  2A29              bgt.b   loc_FFF3673D  ; XREF OUT: 0xFFF3673D:loc_FFF3673D
  FFF36716  6631              mov.l   #3, r1
  FFF36718  2E25              bra.b   loc_FFF3673D  ; XREF OUT: 0xFFF3673D:loc_FFF3673D
loc_FFF3671A:
  ; XREF IN: 0xFFF3670D(Code_Near_Jump)
  FFF3671A  B101              movu.b  arg_0[sp], r1
  FFF3671C  FD78C1C000        tst     #0C0h, r1
  FFF36721  2013              beq.b   loc_FFF36734  ; XREF OUT: 0xFFF36734:loc_FFF36734
  FFF36723  6861              shlr    #6, r1
  FFF36725  755416            cmp     #16h, r4
  FFF36728  2B15              ble.b   loc_FFF3673D  ; XREF OUT: 0xFFF3673D:loc_FFF3673D
  FFF3672A  6661              mov.l   #6, r1
  FFF3672C  75541B            cmp     #1Bh, r4
  FFF3672F  2A0E              bgt.b   loc_FFF3673D  ; XREF OUT: 0xFFF3673D:loc_FFF3673D
  FFF36731  6651              mov.l   #5, r1
  FFF36733  0A                bra.s   loc_FFF3673D  ; XREF OUT: 0xFFF3673D:loc_FFF3673D
loc_FFF36734:
  ; XREF IN: 0xFFF36721(Code_Near_Jump)
  FFF36734  6641              mov.l   #4, r1
  FFF36736  755416            cmp     #16h, r4
  FFF36739  2A04              bgt.b   loc_FFF3673D  ; XREF OUT: 0xFFF3673D:loc_FFF3673D
  FFF3673B  6601              mov.l   #0, r1
loc_FFF3673D:
  ; XREF IN: 0xFFF36714(Code_Near_Jump), 0xFFF36718(Code_Near_Jump), 0xFFF36728(Code_Near_Jump), 0xFFF3672F(Code_Near_Jump), 0xFFF36733(Code_Near_Jump), 0xFFF36739(Code_Near_Jump)
  FFF3673D  5B11              movu.b  r1, r1
  FFF3673F  02                rts
