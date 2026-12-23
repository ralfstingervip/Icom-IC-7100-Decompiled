; ============================================================================
; Function: sub_FFF76FC0
; Address:  0xFFF76FC0 - 0xFFF7700C (size=76 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF77045 (sub_FFF7700C) [Code_Near_Call]
;   <- 0xFFF77256 (sub_FFF7724A) [Code_Near_Call]
;   <- 0xFFF77351 (sub_FFF772ED) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76F15 (sub_FFF76F15) [Code_Near_Call]
; ============================================================================

sub_FFF76FC0:
  ; XREF IN: 0xFFF77045(Code_Near_Call), 0xFFF77256(Code_Near_Call), 0xFFF77351(Code_Near_Call)
  FFF76FC0  6E67              pushm   r6-r7
  FFF76FC2  B914              movu.w  8[r1], r4
  FFF76FC4  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76FCA  EF16              mov.l   r1, r6
  FFF76FCC  EC57              mov.l   [r5], r7
  FFF76FCE  EF45              mov.l   r4, r5
  FFF76FD0  7CF4              btst    #0Fh, r4
  FFF76FD2  200D              beq.b   loc_FFF76FDF  ; XREF OUT: 0xFFF76FDF:loc_FFF76FDF
  FFF76FD4  7AF4              bclr    #0Fh, r4
  FFF76FD6  9164              mov.w   r4, 8[r6]
  FFF76FD8  EF61              mov.l   r6, r1
  FFF76FDA  393BFF            bsr.w   sub_FFF76F15  ; XREF OUT: 0xFFF76F15:sub_FFF76F15
  FFF76FDD  B965              movu.w  8[r6], r5
loc_FFF76FDF:
  ; XREF IN: 0xFFF76FD2(Code_Near_Jump)
  FFF76FDF  7C05              btst    #0, r5
  FFF76FE1  2014              beq.b   loc_FFF76FF5  ; XREF OUT: 0xFFF76FF5:loc_FFF76FF5
  FFF76FE3  A87C              mov.l   4[r7], r4
  FFF76FE5  7C84              btst    #8, r4
  FFF76FE7  200E              beq.b   loc_FFF76FF5  ; XREF OUT: 0xFFF76FF5:loc_FFF76FF5
  FFF76FE9  7A84              bclr    #8, r4
  FFF76FEB  A07C              mov.l   r4, 4[r7]
  FFF76FED  717128            add     #28h, r7, r1 ; '('
  FFF76FF0  3925FF            bsr.w   sub_FFF76F15  ; XREF OUT: 0xFFF76F15:sub_FFF76F15
  FFF76FF3  B965              movu.w  8[r6], r5
loc_FFF76FF5:
  ; XREF IN: 0xFFF76FE1(Code_Near_Jump), 0xFFF76FE7(Code_Near_Jump)
  FFF76FF5  7C15              btst    #1, r5
  FFF76FF7  2012              beq.b   loc_FFF77009  ; XREF OUT: 0xFFF77009:loc_FFF77009
  FFF76FF9  A87C              mov.l   4[r7], r4
  FFF76FFB  7C94              btst    #9, r4
  FFF76FFD  200C              beq.b   loc_FFF77009  ; XREF OUT: 0xFFF77009:loc_FFF77009
  FFF76FFF  7A94              bclr    #9, r4
  FFF77001  A07C              mov.l   r4, 4[r7]
  FFF77003  717120            add     #20h, r7, r1 ; ' '
  FFF77006  390FFF            bsr.w   sub_FFF76F15  ; XREF OUT: 0xFFF76F15:sub_FFF76F15
loc_FFF77009:
  ; XREF IN: 0xFFF76FF7(Code_Near_Jump), 0xFFF76FFD(Code_Near_Jump)
  FFF77009  3F6702            rtsd    #8, r6-r7
