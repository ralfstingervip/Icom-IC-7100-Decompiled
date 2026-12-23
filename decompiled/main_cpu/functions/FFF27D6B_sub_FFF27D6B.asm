; ============================================================================
; Function: sub_FFF27D6B
; Address:  0xFFF27D6B - 0xFFF27E22 (size=183 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF23764 (sub_FFF23764) [Code_Near_Call]
;   -> 0xFFF27D12 (sub_FFF27D12) [Code_Near_Call]
;   -> 0xFFF27CCA (sub_FFF27CCA) [Code_Near_Call]
; ============================================================================

sub_FFF27D6B:
  ; XREF IN: 0xFFF8485C(Data_Offset)
  FFF27D6B  6E6A              pushm   r6-r10
  FFF27D6D  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF27D73  5844              movu.b  [r4], r4
  FFF27D75  FBA2BFD30000      mov.l   #byte_D3BF, r10  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF27D7B  751424            mul     #24h, r4 ; '$'
  FFF27D7E  4B4A              add     r4, r10
  FFF27D80  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF27D86  F54232            btst    #2, 32h[r4].b
  FFF27D89  2116              bne.b   loc_FFF27D9F  ; XREF OUT: 0xFFF27D9F:loc_FFF27D9F
  FFF27D8B  FB520FD60000      mov.l   #byte_D60F, r5  ; XREF OUT: 0x0000D60F:byte_D60F
  FFF27D91  EFA1              mov.l   r10, r1
  FFF27D93  5857              movu.b  [r5], r7
  FFF27D95  05CFB9FF          bsr.a   sub_FFF23764  ; XREF OUT: 0xFFF23764:sub_FFF23764
  FFF27D99  5819              movu.b  [r1], r9
  FFF27D9B  6696              mov.l   #9, r6
  FFF27D9D  2E1D              bra.b   loc_FFF27DBA  ; XREF OUT: 0xFFF27DBA:loc_FFF27DBA
loc_FFF27D9F:
  ; XREF IN: 0xFFF27D89(Code_Near_Jump)
  FFF27D9F  594732            movu.b  32h[r4], r7
  FFF27DA2  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF27DA8  6437              and     #3, r7
  FFF27DAA  66E6              mov.l   #0Eh, r6
  FFF27DAC  F457              btst    #7, [r5].b
  FFF27DAE  1B                bne.s   loc_FFF27DB1  ; XREF OUT: 0xFFF27DB1:loc_FFF27DB1
  FFF27DAF  6606              mov.l   #0, r6
loc_FFF27DB1:
  ; XREF IN: 0xFFF27DAE(Code_Near_Jump)
  FFF27DB1  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF27DB7  595933            movu.b  33h[r5], r9
loc_FFF27DBA:
  ; XREF IN: 0xFFF27D9D(Code_Near_Jump)
  FFF27DBA  FB12A2B20000      mov.l   #byte_B2A2, r1  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF27DC0  754314            mov.l   #14h, r3
  FFF27DC3  754220            mov.l   #20h, r2 ; ' '
  FFF27DC6  7F88              sstr.b
  FFF27DC8  FB82B8B20000      mov.l   #byte_B2B8, r8  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF27DCE  EF81              mov.l   r8, r1
  FFF27DD0  66A3              mov.l   #0Ah, r3
  FFF27DD2  754220            mov.l   #20h, r2 ; ' '
  FFF27DD5  7F88              sstr.b
  FFF27DD7  6106              cmp     #0, r6
  FFF27DD9  2020              beq.b   loc_FFF27DF9  ; XREF OUT: 0xFFF27DF9:loc_FFF27DF9
  FFF27DDB  6107              cmp     #0, r7
  FFF27DDD  1B                bne.s   loc_FFF27DE0  ; XREF OUT: 0xFFF27DE0:loc_FFF27DE0
  FFF27DDE  6246              add     #4, r6
loc_FFF27DE0:
  ; XREF IN: 0xFFF27DDD(Code_Near_Jump)
  FFF27DE0  EF75              mov.l   r7, r5
  FFF27DE2  FB22F8BAF9FF      mov.l   #unk_FFF9BAF8, r2  ; XREF OUT: 0xFFF9BAF8:unk_FFF9BAF8
  FFF27DE8  751512            mul     #12h, r5
  FFF27DEB  5B66              movu.b  r6, r6
  FFF27DED  FB12A2B20000      mov.l   #byte_B2A2, r1  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF27DF3  4B52              add     r5, r2
  FFF27DF5  EF63              mov.l   r6, r3
  FFF27DF7  7F8F              smovf
loc_FFF27DF9:
  ; XREF IN: 0xFFF27DD9(Code_Near_Jump)
  FFF27DF9  6127              cmp     #2, r7
  FFF27DFB  2118              bne.b   loc_FFF27E13  ; XREF OUT: 0xFFF27E13:loc_FFF27E13
  FFF27DFD  F5A005            btst    #0, 5[r10].b
  FFF27E00  FCDB42            scgeu.l r4
  FFF27E03  F5A706            btst    #7, 6[r10].b
  FFF27E06  FCDB32            scgeu.l r3
  FFF27E09  EF81              mov.l   r8, r1
  FFF27E0B  EF92              mov.l   r9, r2
  FFF27E0D  3905FF            bsr.w   sub_FFF27D12  ; XREF OUT: 0xFFF27D12:sub_FFF27D12
  FFF27E10  3F6A05            rtsd    #14h, r6-r10
loc_FFF27E13:
  ; XREF IN: 0xFFF27DFB(Code_Near_Jump)
  FFF27E13  6106              cmp     #0, r6
  FFF27E15  FCDB31            scne.l  r3
  FFF27E18  EF81              mov.l   r8, r1
  FFF27E1A  EF92              mov.l   r9, r2
  FFF27E1C  39AEFE            bsr.w   sub_FFF27CCA  ; XREF OUT: 0xFFF27CCA:sub_FFF27CCA
  FFF27E1F  3F6A05            rtsd    #14h, r6-r10
