; ============================================================================
; Function: sub_FFF6D77F
; Address:  0xFFF6D77F - 0xFFF6D7C9 (size=74 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6D20B (sub_FFF6D174) [Code_Near_Call]
;   <- 0xFFF6D3A7 (sub_FFF6D38E) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF6D6CF (sub_FFF6D6CF) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Jump]
; ============================================================================

sub_FFF6D77F:
  ; XREF IN: 0xFFF6D20B(Code_Near_Call), 0xFFF6D3A7(Code_Near_Jump)
  FFF6D77F  7EA6              push.l  r6
  FFF6D781  5B16              movu.b  r1, r6
  FFF6D783  6106              cmp     #0, r6
  FFF6D785  2119              bne.b   loc_FFF6D79E  ; XREF OUT: 0xFFF6D79E:loc_FFF6D79E
  FFF6D787  057085FC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6D78B  FB42B5200100      mov.l   #byte_120B5, r4  ; XREF OUT: 0x000120B5:byte_120B5
  FFF6D791  C346              mov.b   r6, [r4]
  FFF6D793  FB42B4200100      mov.l   #byte_120B4, r4  ; XREF OUT: 0x000120B4:byte_120B4
  FFF6D799  F84400            mov.b   #0, [r4]
  FFF6D79C  2E27              bra.b   loc_FFF6D7C3  ; XREF OUT: 0xFFF6D7C3:loc_FFF6D7C3
loc_FFF6D79E:
  ; XREF IN: 0xFFF6D785(Code_Near_Jump)
  FFF6D79E  6601              mov.l   #0, r1
  FFF6D7A0  6126              cmp     #2, r6
  FFF6D7A2  19                bne.s   loc_FFF6D7AB  ; XREF OUT: 0xFFF6D7AB:loc_FFF6D7AB
  FFF6D7A3  FB42B6200100      mov.l   #byte_120B6, r4  ; XREF OUT: 0x000120B6:byte_120B6
  FFF6D7A9  5841              movu.b  [r4], r1
loc_FFF6D7AB:
  ; XREF IN: 0xFFF6D7A2(Code_Near_Jump)
  FFF6D7AB  3924FF            bsr.w   sub_FFF6D6CF  ; XREF OUT: 0xFFF6D6CF:sub_FFF6D6CF
  FFF6D7AE  054985FC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6D7B2  FB42B5200100      mov.l   #byte_120B5, r4  ; XREF OUT: 0x000120B5:byte_120B5
  FFF6D7B8  C346              mov.b   r6, [r4]
  FFF6D7BA  FB42B4200100      mov.l   #byte_120B4, r4  ; XREF OUT: 0x000120B4:byte_120B4
  FFF6D7C0  F844FF            mov.b   #-1, [r4]
loc_FFF6D7C3:
  ; XREF IN: 0xFFF6D79C(Code_Near_Jump)
  FFF6D7C3  7EB6              pop     r6
  FFF6D7C5  044F85FC          bra.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
