; ============================================================================
; Function: sub_FFF38BB6
; Address:  0xFFF38BB6 - 0xFFF38BFF (size=73 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF38BB6:
  ; XREF IN: 0xFFF38C03(Data_Offset)
  FFF38BB6  7EA6              push.l  r6
  FFF38BB8  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF38BBE  5845              movu.b  [r4], r5
  FFF38BC0  FB2204FEF7FF      mov.l   #unk_FFF7FE04, r2  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF38BC6  751530            mul     #30h, r5 ; '0'
  FFF38BC9  4B52              add     r5, r2
  FFF38BCB  AAAB              mov.l   2Ch[r2], r3
  FFF38BCD  AA24              mov.l   20h[r2], r4
  FFF38BCF  4843              add     [r4], r3
  FFF38BD1  5836              movu.b  [r3], r6
  FFF38BD3  390BE8            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38BD6  755654            cmp     #54h, r6 ; 'T'
  FFF38BD9  2114              bne.b   loc_FFF38BED  ; XREF OUT: 0xFFF38BED:loc_FFF38BED
  FFF38BDB  FB328F8BF3FF      mov.l   #sub_FFF38B8F, r3  ; XREF OUT: 0xFFF38B8F:sub_FFF38B8F
  FFF38BE1  FB22748BF3FF      mov.l   #sub_FFF38B74, r2  ; XREF OUT: 0xFFF38B74:sub_FFF38B74
  FFF38BE7  6604              mov.l   #0, r4
  FFF38BE9  6651              mov.l   #5, r1
  FFF38BEB  2E0E              bra.b   loc_FFF38BF9  ; XREF OUT: 0xFFF38BF9:loc_FFF38BF9
loc_FFF38BED:
  ; XREF IN: 0xFFF38BD9(Code_Near_Jump)
  FFF38BED  6603              mov.l   #0, r3
  FFF38BEF  EF34              mov.l   r3, r4
  FFF38BF1  FB22A68BF3FF      mov.l   #sub_FFF38BA6, r2  ; XREF OUT: 0xFFF38BA6:sub_FFF38BA6
  FFF38BF7  6671              mov.l   #7, r1
loc_FFF38BF9:
  ; XREF IN: 0xFFF38BEB(Code_Near_Jump)
  FFF38BF9  7EB6              pop     r6
  FFF38BFB  047283FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
