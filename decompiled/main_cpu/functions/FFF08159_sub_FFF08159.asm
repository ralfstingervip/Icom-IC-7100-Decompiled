; ============================================================================
; Function: sub_FFF08159
; Address:  0xFFF08159 - 0xFFF0818E (size=53 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF39EB9 (sub_FFF39EB9) [Code_Near_Call]
; ============================================================================

sub_FFF08159:
  ; XREF IN: 0xFFF7D624(Data_Offset)
  FFF08159  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0815F  B0D4              movu.b  2[r5], r4
  FFF08161  6621              mov.l   #2, r1
  FFF08163  7554A1            cmp     #-5Fh, r4
  FFF08166  2927              blt.b   loc_FFF0818D  ; XREF OUT: 0xFFF0818D:loc_FFF0818D
  FFF08168  7554A7            cmp     #-59h, r4
  FFF0816B  2A22              bgt.b   loc_FFF0818D  ; XREF OUT: 0xFFF0818D:loc_FFF0818D
  FFF0816D  64F4              and     #0Fh, r4
  FFF0816F  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF08175  7145FF            add     #-1, r4, r5
  FFF08178  593431            movu.b  31h[r3], r4
  FFF0817B  6475              and     #7, r5
  FFF0817D  75241F            and     #1Fh, r4
  FFF08180  6C55              shll    #5, r5
  FFF08182  5754              or      r5, r4
  FFF08184  C73431            mov.b   r4, 31h[r3]
  FFF08187  05321D03          bsr.a   sub_FFF39EB9  ; XREF OUT: 0xFFF39EB9:sub_FFF39EB9
  FFF0818B  6601              mov.l   #0, r1
loc_FFF0818D:
  ; XREF IN: 0xFFF08166(Code_Near_Jump), 0xFFF0816B(Code_Near_Jump)
  FFF0818D  02                rts
