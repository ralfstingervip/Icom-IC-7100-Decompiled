; ============================================================================
; Function: sub_FFF6D10D
; Address:  0xFFF6D10D - 0xFFF6D174 (size=103 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64DC9 (sub_FFF64D38) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BF81 (sub_FFF6BF81) [Code_Near_Call]
; ============================================================================

sub_FFF6D10D:
  ; XREF IN: 0xFFF64DC9(Code_Near_Call)
  FFF6D10D  6602              mov.l   #0, r2
  FFF6D10F  FB42B4200100      mov.l   #byte_120B4, r4  ; XREF OUT: 0x000120B4:byte_120B4
  FFF6D115  C342              mov.b   r2, [r4]
  FFF6D117  FB42B6200100      mov.l   #byte_120B6, r4  ; XREF OUT: 0x000120B6:byte_120B6
  FFF6D11D  C342              mov.b   r2, [r4]
  FFF6D11F  FB42B5200100      mov.l   #byte_120B5, r4  ; XREF OUT: 0x000120B5:byte_120B5
  FFF6D125  C342              mov.b   r2, [r4]
  FFF6D127  FB12C0880000      mov.l   #byte_88C0, r1  ; XREF OUT: 0x000088C0:byte_88C0
  FFF6D12D  EF23              mov.l   r2, r3
  FFF6D12F  0552EEFF          bsr.a   sub_FFF6BF81  ; XREF OUT: 0xFFF6BF81:sub_FFF6BF81
  FFF6D133  6605              mov.l   #0, r5
  FFF6D135  FB42C0880000      mov.l   #byte_88C0, r4  ; XREF OUT: 0x000088C0:byte_88C0
  FFF6D13B  90C5              mov.w   r5, 4[r4]
  FFF6D13D  FB42B9200100      mov.l   #byte_120B9, r4  ; XREF OUT: 0x000120B9:byte_120B9
  FFF6D143  C345              mov.b   r5, [r4]
  FFF6D145  FB425C260000      mov.l   #byte_265C, r4  ; XREF OUT: 0x0000265C:byte_265C
  FFF6D14B  F846FF            mov.l   #-1, [r4]
  FFF6D14E  FB4260260000      mov.l   #byte_2660, r4  ; XREF OUT: 0x00002660:byte_2660
  FFF6D154  E345              mov.l   r5, [r4]
  FFF6D156  FB42B7200100      mov.l   #byte_120B7, r4  ; XREF OUT: 0x000120B7:byte_120B7
  FFF6D15C  C345              mov.b   r5, [r4]
  FFF6D15E  FB42B8200100      mov.l   #byte_120B8, r4  ; XREF OUT: 0x000120B8:byte_120B8
  FFF6D164  C345              mov.b   r5, [r4]
  FFF6D166  FB4268250000      mov.l   #byte_2568, r4  ; XREF OUT: 0x00002568:byte_2568
  FFF6D16C  5845              movu.b  [r4], r5
  FFF6D16E  75251F            and     #1Fh, r5
  FFF6D171  C345              mov.b   r5, [r4]
  FFF6D173  02                rts
