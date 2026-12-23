; ============================================================================
; Function: sub_19A50
; Address:  0x00019A50 - 0x00019A63 (size=19 bytes, chunks=1)
; Callers (9):
;   <- 0x000126EB (sub_126D3) [Code_Near_Call]
;   <- 0x000126F6 (sub_126D3) [Code_Near_Call]
;   <- 0x00012704 (sub_126D3) [Code_Near_Call]
;   <- 0x00012718 (sub_126D3) [Code_Near_Call]
;   <- 0x00012728 (sub_126D3) [Code_Near_Call]
;   <- 0x00016BB0 (sub_16B6E) [Code_Near_Call]
;   <- 0x00020AB7 (sub_20A10) [Code_Near_Call]
;   <- 0x00020AD9 (sub_20A10) [Code_Near_Call]
;   <- 0x00020AFA (sub_20A10) [Code_Near_Call]
; ============================================================================

sub_19A50:
  ; XREF IN: 0x000126EB(Code_Near_Call), 0x000126F6(Code_Near_Call), 0x00012704(Code_Near_Call), 0x00012718(Code_Near_Call), 0x00012728(Code_Near_Call), 0x00016BB0(Code_Near_Call), 0x00020AB7(Code_Near_Call), 0x00020AD9(Code_Near_Call), ... (+1)
  00019A50  5016              psh     AC1
  00019A52  2304              || mov AC0, T0
  00019A54  D30000            mpym    IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00019A57  5842              mac     AC1, T0, AC0, AC1
  00019A59  D3000C            mpymu   IER0, T0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00019A5C  101310            add     AC1 << #16, AC0
  00019A5F  4F01              || aadd #1, SP
  00019A61  4804              ret
