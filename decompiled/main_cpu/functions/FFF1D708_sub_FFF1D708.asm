; ============================================================================
; Function: sub_FFF1D708
; Address:  0xFFF1D708 - 0xFFF1D739 (size=49 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1D7B1 (sub_FFF1D739) [Code_Near_Call]
;   <- 0xFFF1F1FB (sub_FFF1F1F9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Jump]
; ============================================================================

sub_FFF1D708:
  ; XREF IN: 0xFFF1D7B1(Code_Near_Call), 0xFFF1F1FB(Code_Near_Call)
  FFF1D708  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF1D70E  F457              btst    #7, [r5].b
  FFF1D710  2126              bne.b   loc_FFF1D736  ; XREF OUT: 0xFFF1D736:loc_FFF1D736
  FFF1D712  FB22ADD50000      mov.l   #byte_D5AD, r2  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF1D718  5823              movu.b  [r2], r3
  FFF1D71A  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF1D720  EF45              mov.l   r4, r5
  FFF1D722  6103              cmp     #0, r3
  FFF1D724  14                beq.s   loc_FFF1D728  ; XREF OUT: 0xFFF1D728:loc_FFF1D728
  FFF1D725  714524            add     #24h, r4, r5 ; '$'
loc_FFF1D728:
  ; XREF IN: 0xFFF1D724(Code_Near_Jump)
  FFF1D728  B151              movu.b  4[r5], r1
  FFF1D72A  F55705            btst    #7, 5[r5].b
  FFF1D72D  FCDB22            scgeu.l r2
  FFF1D730  64F1              and     #0Fh, r1
  FFF1D732  04550DFF          bra.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
loc_FFF1D736:
  ; XREF IN: 0xFFF1D710(Code_Near_Jump)
  FFF1D736  6601              mov.l   #0, r1
  FFF1D738  02                rts
