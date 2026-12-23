; ============================================================================
; Function: sub_FFF7B5FB
; Address:  0xFFF7B5FB - 0xFFF7B621 (size=38 bytes, chunks=1)
; Callers (300):
;   <- 0xFFF05301 (sub_FFF05171) [Code_Near_Call]
;   <- 0xFFF06015 (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF06048 (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF06084 (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF0616D (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF061A0 (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF061AE (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF0733E (sub_FFF07324) [Code_Near_Call]
;   <- 0xFFF0755C (sub_FFF0752D) [Code_Near_Call]
;   <- 0xFFF0781F (sub_FFF076D6) [Code_Near_Call]
;   <- 0xFFF08F89 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF09057 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF09BFE (sub_FFF09BED) [Code_Near_Call]
;   <- 0xFFF09C5D (sub_FFF09C4D) [Code_Near_Call]
;   <- 0xFFF0A242 (sub_FFF0A1FA) [Code_Near_Call]
;   <- 0xFFF0A329 (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF0A33A (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF0A34A (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF0A364 (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF0C76B (sub_FFF0C816) [Code_Near_Call]
;   <- 0xFFF0DCC1 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF1421C (sub_FFF14213) [Code_Near_Call]
;   <- 0xFFF158A5 (sub_FFF15877) [Code_Near_Call]
;   <- 0xFFF158C2 (sub_FFF158B3) [Code_Near_Call]
;   <- 0xFFF1735D (sub_FFF1733D) [Code_Near_Call]
;   <- 0xFFF18216 (sub_FFF1811E) [Code_Near_Call]
;   <- 0xFFF18278 (sub_FFF1825F) [Code_Near_Call]
;   <- 0xFFF1B3C3 (sub_FFF1B387) [Code_Near_Call]
;   <- 0xFFF1C416 (sub_FFF1C3DE) [Code_Near_Call]
;   <- 0xFFF1D561 (sub_FFF1D541) [Code_Near_Call]
;   <- 0xFFF1D5C0 (sub_FFF1D575) [Code_Near_Call]
;   <- 0xFFF1D5D6 (sub_FFF1D575) [Code_Near_Call]
;   <- 0xFFF1D60C (sub_FFF1D5ED) [Code_Near_Call]
;   <- 0xFFF1D641 (sub_FFF1D620) [Code_Near_Call]
;   <- 0xFFF1D682 (sub_FFF1D658) [Code_Near_Call]
;   <- 0xFFF1D975 (sub_FFF1D8CA) [Code_Near_Call]
;   <- 0xFFF1DF38 (sub_FFF1DECF) [Code_Near_Call]
;   <- 0xFFF227B0 (sub_FFF22762) [Code_Near_Call]
;   <- 0xFFF28027 (sub_FFF2800A) [Code_Near_Call]
;   <- 0xFFF29323 (sub_FFF29306) [Code_Near_Call]
;   <- 0xFFF2A6BE (sub_FFF2A690) [Code_Near_Call]
;   <- 0xFFF2A894 (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF2BAF1 (sub_FFF2B8AD) [Code_Near_Call]
;   <- 0xFFF2BB19 (sub_FFF2B8AD) [Code_Near_Call]
;   <- 0xFFF2CD51 (sub_FFF2CCBC) [Code_Near_Call]
;   <- 0xFFF2CDB5 (sub_FFF2CD5F) [Code_Near_Call]
;   <- 0xFFF2D0F4 (sub_FFF2D0AE) [Code_Near_Call]
;   <- 0xFFF2D11E (sub_FFF2D10F) [Code_Near_Call]
;   <- 0xFFF2D1CF (sub_FFF2D1AC) [Code_Near_Call]
;   <- 0xFFF2D36C (sub_FFF2D34E) [Code_Near_Call]
;   ... (250 more callers)
; ============================================================================

sub_FFF7B5FB:
  ; XREF IN: 0xFFF05301(Code_Near_Call), 0xFFF06015(Code_Near_Call), 0xFFF06048(Code_Near_Call), 0xFFF06084(Code_Near_Call), 0xFFF0616D(Code_Near_Call), 0xFFF061A0(Code_Near_Call), 0xFFF061AE(Code_Near_Call), 0xFFF0733E(Code_Near_Call), ... (+292)
  FFF7B5FB  EF3F              mov.l   r3, r15
  FFF7B5FD  6103              cmp     #0, r3
  FFF7B5FF  201F              beq.b   loc_FFF7B61E  ; XREF OUT: 0xFFF7B61E:loc_FFF7B61E
  FFF7B601  6603              mov.l   #0, r3
  FFF7B603  2E0D              bra.b   loc_FFF7B610  ; XREF OUT: 0xFFF7B610:loc_FFF7B610
loc_FFF7B605:
  ; XREF IN: 0xFFF7B612(Code_Near_Jump)
  FFF7B605  FD3814            movu.b  [r1+], r4
  FFF7B608  FD3825            movu.b  [r2+], r5
  FFF7B60B  4754              cmp     r5, r4
  FFF7B60D  1F                bne.s   loc_FFF7B614  ; XREF OUT: 0xFFF7B614:loc_FFF7B614
  FFF7B60E  6213              add     #1, r3
loc_FFF7B610:
  ; XREF IN: 0xFFF7B603(Code_Near_Jump)
  FFF7B610  47F3              cmp     r15, r3
  FFF7B612  23F3              bltu.b  loc_FFF7B605  ; XREF OUT: 0xFFF7B605:loc_FFF7B605
loc_FFF7B614:
  ; XREF IN: 0xFFF7B60D(Code_Near_Jump)
  FFF7B614  6011              sub     #1, r1
  FFF7B616  5811              movu.b  [r1], r1
  FFF7B618  7125FF            add     #-1, r2, r5
  FFF7B61B  4051              sub     [r5], r1
  FFF7B61D  02                rts
loc_FFF7B61E:
  ; XREF IN: 0xFFF7B5FF(Code_Near_Jump)
  FFF7B61E  6601              mov.l   #0, r1
  FFF7B620  02                rts
