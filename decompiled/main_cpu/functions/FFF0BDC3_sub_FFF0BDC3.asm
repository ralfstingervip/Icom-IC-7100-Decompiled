; ============================================================================
; Function: sub_FFF0BDC3
; Address:  0xFFF0BDC3 - 0xFFF0BDF1 (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0BD2F (sub_FFF0BBF7) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF0BDAD (sub_FFF0BDAD) [Code_Near_Call]
;   -> 0xFFF0ACB6 (sub_FFF0ACB6) [Code_Near_Call]
;   -> 0xFFF0BE0D (sub_FFF0BE0D) [Code_Near_Call]
;   -> 0xFFF24386 (sub_FFF24386) [Code_Near_Jump]
; ============================================================================

sub_FFF0BDC3:
  ; XREF IN: 0xFFF0BD2F(Code_Near_Call)
  FFF0BDC3  FB42F8AA0000      mov.l   #byte_AAF8, r4  ; XREF OUT: 0x0000AAF8:byte_AAF8
  FFF0BDC9  5845              movu.b  [r4], r5
  FFF0BDCB  6135              cmp     #3, r5
  FFF0BDCD  14                beq.s   loc_FFF0BDD1  ; XREF OUT: 0xFFF0BDD1:loc_FFF0BDD1
  FFF0BDCE  39DFFF            bsr.w   sub_FFF0BDAD  ; XREF OUT: 0xFFF0BDAD:sub_FFF0BDAD
loc_FFF0BDD1:
  ; XREF IN: 0xFFF0BDCD(Code_Near_Jump)
  FFF0BDD1  FB523D8A0000      mov.l   #byte_8A3D, r5  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF0BDD7  F05F              bclr    #7, [r5].b
  FFF0BDD9  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0BDDF  F05E              bclr    #6, [r5].b
  FFF0BDE1  B04D              movu.b  1[r4], r5
  FFF0BDE3  6115              cmp     #1, r5
  FFF0BDE5  2B08              ble.b   loc_FFF0BDED  ; XREF OUT: 0xFFF0BDED:loc_FFF0BDED
  FFF0BDE7  39CFEE            bsr.w   sub_FFF0ACB6  ; XREF OUT: 0xFFF0ACB6:sub_FFF0ACB6
  FFF0BDEA  392300            bsr.w   sub_FFF0BE0D  ; XREF OUT: 0xFFF0BE0D:sub_FFF0BE0D
loc_FFF0BDED:
  ; XREF IN: 0xFFF0BDE5(Code_Near_Jump)
  FFF0BDED  04998501          bra.a   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
