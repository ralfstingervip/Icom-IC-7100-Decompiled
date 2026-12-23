; ============================================================================
; Function: sub_FFF2D3E7
; Address:  0xFFF2D3E7 - 0xFFF2D43A (size=83 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF2D037 (sub_FFF2D037) [Code_Near_Call]
; ============================================================================

sub_FFF2D3E7:
  ; XREF IN: 0xFFF85C8C(Data_Offset)
  FFF2D3E7  6E69              pushm   r6-r9
  FFF2D3E9  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D3EF  B05D              movu.b  1[r5], r5
  FFF2D3F1  EF18              mov.l   r1, r8
  FFF2D3F3  EF57              mov.l   r5, r7
  FFF2D3F5  FB6237BF0000      mov.l   #byte_BF37, r6  ; XREF OUT: 0x0000BF37:byte_BF37
  FFF2D3FB  751518            mul     #18h, r5
  FFF2D3FE  EF29              mov.l   r2, r9
  FFF2D400  FF2165            add     r6, r5, r1
  FFF2D403  754318            mov.l   #18h, r3
  FFF2D406  EF82              mov.l   r8, r2
  FFF2D408  05F3E104          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2D40C  6101              cmp     #0, r1
  FFF2D40E  2024              beq.b   loc_FFF2D432  ; XREF OUT: 0xFFF2D432:loc_FFF2D432
  FFF2D410  EF75              mov.l   r7, r5
  FFF2D412  751518            mul     #18h, r5
  FFF2D415  4B56              add     r5, r6
  FFF2D417  EF61              mov.l   r6, r1
  FFF2D419  754318            mov.l   #18h, r3
  FFF2D41C  EF82              mov.l   r8, r2
  FFF2D41E  7F8F              smovf
  FFF2D420  EF61              mov.l   r6, r1
  FFF2D422  7544FF            mov.l   #-1, r4
  FFF2D425  754320            mov.l   #20h, r3 ; ' '
  FFF2D428  754218            mov.l   #18h, r2
  FFF2D42B  0528ACFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2D42F  3908FC            bsr.w   sub_FFF2D037  ; XREF OUT: 0xFFF2D037:sub_FFF2D037
loc_FFF2D432:
  ; XREF IN: 0xFFF2D40E(Code_Near_Jump)
  FFF2D432  F89404            mov.b   #4, [r9]
  FFF2D435  6611              mov.l   #1, r1
  FFF2D437  3F6904            rtsd    #10h, r6-r9
