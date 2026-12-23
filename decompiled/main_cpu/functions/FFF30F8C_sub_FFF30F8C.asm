; ============================================================================
; Function: sub_FFF30F8C
; Address:  0xFFF30F8C - 0xFFF30FF1 (size=101 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF310A4 (sub_FFF3104F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Jump]
; ============================================================================

sub_FFF30F8C:
  ; XREF IN: 0xFFF310A4(Code_Near_Call)
  FFF30F8C  6E6B              pushm   r6-r11
  FFF30F8E  FB4228EAF9FF      mov.l   #a20, r4; "20"  ; XREF OUT: 0xFFF9EA28:a20
  FFF30F94  D041              mov.w   [r4], [r1]
  FFF30F96  EF18              mov.l   r1, r8
  FFF30F98  6626              mov.l   #2, r6
  FFF30F9A  6607              mov.l   #0, r7
  FFF30F9C  712B02            add     #2, r2, r11
  FFF30F9F  EF2A              mov.l   r2, r10
  FFF30FA1  712901            add     #1, r2, r9
loc_FFF30FA4:
  ; XREF IN: 0xFFF30FC5(Code_Near_Jump)
  FFF30FA4  EFB2              mov.l   r11, r2
loc_FFF30FA6:
  ; XREF IN: 0xFFF30FCB(Code_Near_Jump)
  FFF30FA6  5B66              movu.b  r6, r6
  FFF30FA8  FF2186            add     r8, r6, r1
  FFF30FAB  6613              mov.l   #1, r3
  FFF30FAD  05259DFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF30FB1  6226              add     #2, r6
loc_FFF30FB3:
  ; XREF IN: 0xFFF30FE0(Code_Near_Jump)
  FFF30FB3  5B66              movu.b  r6, r6
  FFF30FB5  75452F            mov.l   #2Fh, r5 ; '/'
  FFF30FB8  FE0685            mov.b   r5, [r6, r8]
  FFF30FBB  6216              add     #1, r6
loc_FFF30FBD:
  ; XREF IN: 0xFFF30FDE(Code_Near_Jump)
  FFF30FBD  6217              add     #1, r7
  FFF30FBF  6137              cmp     #3, r7
  FFF30FC1  2821              bge.b   loc_FFF30FE2  ; XREF OUT: 0xFFF30FE2:loc_FFF30FE2
  FFF30FC3  6107              cmp     #0, r7
  FFF30FC5  20DF              beq.b   loc_FFF30FA4  ; XREF OUT: 0xFFF30FA4:loc_FFF30FA4
  FFF30FC7  EF92              mov.l   r9, r2
  FFF30FC9  6117              cmp     #1, r7
  FFF30FCB  20DB              beq.b   loc_FFF30FA6  ; XREF OUT: 0xFFF30FA6:loc_FFF30FA6
  FFF30FCD  5B66              movu.b  r6, r6
  FFF30FCF  FF2186            add     r8, r6, r1
  FFF30FD2  6613              mov.l   #1, r3
  FFF30FD4  EFA2              mov.l   r10, r2
  FFF30FD6  05FC9CFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF30FDA  6226              add     #2, r6
  FFF30FDC  6127              cmp     #2, r7
  FFF30FDE  28DF              bge.b   loc_FFF30FBD  ; XREF OUT: 0xFFF30FBD:loc_FFF30FBD
  FFF30FE0  2ED3              bra.b   loc_FFF30FB3  ; XREF OUT: 0xFFF30FB3:loc_FFF30FB3
loc_FFF30FE2:
  ; XREF IN: 0xFFF30FC1(Code_Near_Jump)
  FFF30FE2  66F4              mov.l   #0Fh, r4
  FFF30FE4  754330            mov.l   #30h, r3 ; '0'
  FFF30FE7  66A2              mov.l   #0Ah, r2
  FFF30FE9  EF81              mov.l   r8, r1
  FFF30FEB  6F6B              popm    r6-r11
  FFF30FED  046670FF          bra.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
