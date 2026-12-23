; ============================================================================
; Function: sub_FFF6BEEC
; Address:  0xFFF6BEEC - 0xFFF6BF11 (size=37 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1FE8E (sub_FFF1FE8E) [Code_Near_Call]
;   <- 0xFFF41BD0 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF6BE66 (sub_FFF6B1BC) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFF660C9 (sub_FFF660C9) [Code_Near_Jump]
;   -> 0xFFF6BEAA (sub_FFF6BEAA) [Code_Near_Call]
;   -> 0xFFF661B5 (sub_FFF661B5) [Code_Near_Jump]
;   -> 0xFFF6BECB (sub_FFF6BECB) [Code_Near_Call]
;   -> 0xFFF65FB6 (sub_FFF65FB6) [Code_Near_Jump]
; ============================================================================

sub_FFF6BEEC:
  ; XREF IN: 0xFFF1FE8E(Code_Near_Call), 0xFFF41BD0(Code_Near_Call), 0xFFF6BE66(Code_Near_Jump)
  FFF6BEEC  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6BEF2  B94D              movu.w  0Ah[r4], r5
  FFF6BEF4  755536            cmp     #36h, r5 ; '6'
  FFF6BEF7  1D                bne.s   loc_FFF6BEFC  ; XREF OUT: 0xFFF6BEFC:loc_FFF6BEFC
  FFF6BEF8  04D1A1FF          bra.a   sub_FFF660C9  ; XREF OUT: 0xFFF660C9:sub_FFF660C9
loc_FFF6BEFC:
  ; XREF IN: 0xFFF6BEF7(Code_Near_Jump)
  FFF6BEFC  39AEFF            bsr.w   sub_FFF6BEAA  ; XREF OUT: 0xFFF6BEAA:sub_FFF6BEAA
  FFF6BEFF  6101              cmp     #0, r1
  FFF6BF01  15                beq.s   loc_FFF6BF06  ; XREF OUT: 0xFFF6BF06:loc_FFF6BF06
  FFF6BF02  04B3A2FF          bra.a   sub_FFF661B5  ; XREF OUT: 0xFFF661B5:sub_FFF661B5
loc_FFF6BF06:
  ; XREF IN: 0xFFF6BF01(Code_Near_Jump)
  FFF6BF06  39C5FF            bsr.w   sub_FFF6BECB  ; XREF OUT: 0xFFF6BECB:sub_FFF6BECB
  FFF6BF09  6101              cmp     #0, r1
  FFF6BF0B  15                beq.s   loc_FFF6BF10  ; XREF OUT: 0xFFF6BF10:loc_FFF6BF10
  FFF6BF0C  04AAA0FF          bra.a   sub_FFF65FB6  ; XREF OUT: 0xFFF65FB6:sub_FFF65FB6
loc_FFF6BF10:
  ; XREF IN: 0xFFF6BF0B(Code_Near_Jump)
  FFF6BF10  02                rts
