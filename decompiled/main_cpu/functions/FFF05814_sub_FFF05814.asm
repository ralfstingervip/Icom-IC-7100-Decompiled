; ============================================================================
; Function: sub_FFF05814
; Address:  0xFFF05814 - 0xFFF05884 (size=112 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF05B69 (sub_FFF05B47) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF057CA (sub_FFF057CA) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF0E49F (sub_FFF0E49F) [Code_Near_Call]
;   -> 0xFFF10C0D (sub_FFF10C0D) [Code_Near_Call]
; ============================================================================

sub_FFF05814:
  ; XREF IN: 0xFFF05B69(Code_Near_Call)
  FFF05814  6E68              pushm   r6-r8
  FFF05816  39B4FF            bsr.w   sub_FFF057CA  ; XREF OUT: 0xFFF057CA:sub_FFF057CA
  FFF05819  6101              cmp     #0, r1
  FFF0581B  2166              bne.b   loc_FFF05881  ; XREF OUT: 0xFFF05881:loc_FFF05881
  FFF0581D  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF05823  B049              movu.b  1[r4], r1
  FFF05825  FB6284020000      mov.l   #byte_284, r6  ; XREF OUT: 0x00000284:byte_284
  FFF0582B  64F1              and     #0Fh, r1
  FFF0582D  EF17              mov.l   r1, r7
  FFF0582F  054A8C00          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF05833  F8690001          mov.w   #100h, [r6]
  FFF05837  EF18              mov.l   r1, r8
  FFF05839  0525BE01          bsr.a   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF0583D  80E1              mov.b   r1, 2[r6]
  FFF0583F  EF71              mov.l   r7, r1
  FFF05841  055E8C00          bsr.a   sub_FFF0E49F  ; XREF OUT: 0xFFF0E49F:sub_FFF0E49F
  FFF05845  82E9              mov.b   r1, 0Bh[r6]
  FFF05847  6615              mov.l   #1, r5
  FFF05849  6118              cmp     #1, r8
  FFF0584B  1B                bne.s   loc_FFF0584E  ; XREF OUT: 0xFFF0584E:loc_FFF0584E
  FFF0584C  6605              mov.l   #0, r5
loc_FFF0584E:
  ; XREF IN: 0xFFF0584B(Code_Near_Jump)
  FFF0584E  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF05854  82E5              mov.b   r5, 0Ah[r6]
  FFF05856  EC45              mov.l   [r4], r5
  FFF05858  A06D              mov.l   r5, 4[r6]
  FFF0585A  A165              mov.l   r5, 10h[r6]
  FFF0585C  05B1B300          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF05860  9161              mov.w   r1, 8[r6]
  FFF05862  05ABB300          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF05866  6604              mov.l   #0, r4
  FFF05868  FB5224DA0000      mov.l   #byte_DA24, r5  ; XREF OUT: 0x0000DA24:byte_DA24
  FFF0586E  C354              mov.b   r4, [r5]
  FFF05870  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF05876  F054              bset    #4, [r5].b
  FFF05878  91E4              mov.w   r4, 0Ch[r6]
  FFF0587A  92E1              mov.w   r1, 14h[r6]
  FFF0587C  3C6E64            mov.b   #64h, 0Eh[r6] ; 'd'
  FFF0587F  F056              bset    #6, [r5].b
loc_FFF05881:
  ; XREF IN: 0xFFF0581B(Code_Near_Jump)
  FFF05881  3F6803            rtsd    #0Ch, r6-r8
