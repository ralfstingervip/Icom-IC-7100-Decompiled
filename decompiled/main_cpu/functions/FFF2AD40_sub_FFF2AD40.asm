; ============================================================================
; Function: sub_FFF2AD40
; Address:  0xFFF2AD40 - 0xFFF2AD77 (size=55 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF21D0F (sub_FFF21C64) [Code_Near_Call]
;   <- 0xFFF2253E (sub_FFF223EC) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF2ADFE (sub_FFF2ADFE) [Code_Near_Call]
;   -> 0xFFF3EF15 (sub_FFF3EF15) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Jump]
; ============================================================================

sub_FFF2AD40:
  ; XREF IN: 0xFFF21D0F(Code_Near_Call), 0xFFF2253E(Code_Near_Call)
  FFF2AD40  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AD46  F5574A            btst    #7, 4Ah[r5].b
  FFF2AD49  202D              beq.b   loc_FFF2AD76  ; XREF OUT: 0xFFF2AD76:loc_FFF2AD76
  FFF2AD4B  5B11              movu.b  r1, r1
  FFF2AD4D  39B100            bsr.w   sub_FFF2ADFE  ; XREF OUT: 0xFFF2ADFE:sub_FFF2ADFE
  FFF2AD50  05C54101          bsr.a   sub_FFF3EF15  ; XREF OUT: 0xFFF3EF15:sub_FFF3EF15
  FFF2AD54  6611              mov.l   #1, r1
  FFF2AD56  0503DAFF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF2AD5A  0511B503          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF2AD5E  05154404          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF2AD62  0594DB03          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF2AD66  054393FE          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF2AD6A  05FC1701          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF2AD6E  05141801          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF2AD72  04361801          bra.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
loc_FFF2AD76:
  ; XREF IN: 0xFFF2AD49(Code_Near_Jump)
  FFF2AD76  02                rts
