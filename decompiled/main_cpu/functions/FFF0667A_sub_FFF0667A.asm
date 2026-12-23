; ============================================================================
; Function: sub_FFF0667A
; Address:  0xFFF0667A - 0xFFF067C5 (size=331 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF068B0 (sub_FFF067C5) [Code_Near_Call]
; Callees (4):
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
;   -> 0xFFF3DC6A (sub_FFF3DC6A) [Code_Near_Call]
;   -> 0xFFF45411 (sub_FFF45411) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF00480: '1.11-E00'
;   0xFFF976C7: 'X.XX-XXX'
;   0xFFF9DC58: '0123456789ABCDEF'
; ============================================================================

sub_FFF0667A:
  ; XREF IN: 0xFFF068B0(Code_Near_Call)
  FFF0667A  6E67              pushm   r6-r7
  FFF0667C  6080              sub     #8, sp
  FFF0667E  6687              mov.l   #8, r7
  FFF06680  FB628004F0FF      mov.l   #str_fw_version, r6; "1.11-E00"  ; XREF OUT: 0xFFF00480:str_fw_version
loc_FFF06686:
  ; XREF IN: 0xFFF0668F(Code_Near_Jump)
  FFF06686  FD3861            movu.b  [r6+], r1
  FFF06689  05F75B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF0668D  6017              sub     #1, r7
  FFF0668F  21F7              bne.b   loc_FFF06686  ; XREF OUT: 0xFFF06686:loc_FFF06686
  FFF06691  05D97503          bsr.a   sub_FFF3DC6A  ; XREF OUT: 0xFFF3DC6A:sub_FFF3DC6A
  FFF06695  6101              cmp     #0, r1
  FFF06697  2117              bne.b   loc_FFF066AE  ; XREF OUT: 0xFFF066AE:loc_FFF066AE
  FFF06699  6687              mov.l   #8, r7
  FFF0669B  FB62C776F9FF      mov.l   #aXXxXxx_0, r6; "X.XX-XXX"  ; XREF OUT: 0xFFF976C7:aXXxXxx_0
loc_FFF066A1:
  ; XREF IN: 0xFFF066AA(Code_Near_Jump)
  FFF066A1  FD3861            movu.b  [r6+], r1
  FFF066A4  05DC5B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF066A8  6017              sub     #1, r7
  FFF066AA  21F7              bne.b   loc_FFF066A1  ; XREF OUT: 0xFFF066A1:loc_FFF066A1
  FFF066AC  2E3A              bra.b   loc_FFF066E6  ; XREF OUT: 0xFFF066E6:loc_FFF066E6
loc_FFF066AE:
  ; XREF IN: 0xFFF06697(Code_Near_Jump)
  FFF066AE  FB624BD90000      mov.l   #byte_D94B, r6  ; XREF OUT: 0x0000D94B:byte_D94B
  FFF066B4  5861              movu.b  [r6], r1
  FFF066B6  05CA5B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF066BA  75412E            mov.l   #2Eh, r1 ; '.'
  FFF066BD  05C35B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF066C1  B069              movu.b  1[r6], r1
  FFF066C3  05BD5B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF066C7  B0E1              movu.b  2[r6], r1
  FFF066C9  05B75B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF066CD  75412D            mov.l   #2Dh, r1 ; '-'
  FFF066D0  05B05B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF066D4  B0E9              movu.b  3[r6], r1
  FFF066D6  05AA5B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF066DA  B161              movu.b  4[r6], r1
  FFF066DC  05A45B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF066E0  B169              movu.b  5[r6], r1
  FFF066E2  059E5B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
loc_FFF066E6:
  ; XREF IN: 0xFFF066AC(Code_Near_Jump)
  FFF066E6  FB52A8B50000      mov.l   #byte_B5A8, r5  ; XREF OUT: 0x0000B5A8:byte_B5A8
  FFF066EC  5855              movu.b  [r5], r5
  FFF066EE  6135              cmp     #3, r5
  FFF066F0  2117              bne.b   loc_FFF06707  ; XREF OUT: 0xFFF06707:loc_FFF06707
  FFF066F2  6687              mov.l   #8, r7
  FFF066F4  FB62C776F9FF      mov.l   #aXXxXxx_0, r6; "X.XX-XXX"  ; XREF OUT: 0xFFF976C7:aXXxXxx_0
loc_FFF066FA:
  ; XREF IN: 0xFFF06703(Code_Near_Jump)
  FFF066FA  FD3861            movu.b  [r6+], r1
  FFF066FD  05835B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06701  6017              sub     #1, r7
  FFF06703  21F7              bne.b   loc_FFF066FA  ; XREF OUT: 0xFFF066FA:loc_FFF066FA
  FFF06705  2E55              bra.b   loc_FFF0675A  ; XREF OUT: 0xFFF0675A:loc_FFF0675A
loc_FFF06707:
  ; XREF IN: 0xFFF066F0(Code_Near_Jump)
  FFF06707  FB62D2B10000      mov.l   #byte_B1D2, r6  ; XREF OUT: 0x0000B1D2:byte_B1D2
  FFF0670D  5865              movu.b  [r6], r5
  FFF0670F  754730            mov.l   #30h, r7 ; '0'
  FFF06712  4B75              add     r7, r5
  FFF06714  5B51              movu.b  r5, r1
  FFF06716  056A5B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF0671A  75412E            mov.l   #2Eh, r1 ; '.'
  FFF0671D  05635B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06721  B06D              movu.b  1[r6], r5
  FFF06723  4B75              add     r7, r5
  FFF06725  5B51              movu.b  r5, r1
  FFF06727  05595B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF0672B  B0E1              movu.b  2[r6], r1
  FFF0672D  4B71              add     r7, r1
  FFF0672F  5B11              movu.b  r1, r1
  FFF06731  054F5B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06735  75412D            mov.l   #2Dh, r1 ; '-'
  FFF06738  05485B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF0673C  B0ED              movu.b  3[r6], r5
  FFF0673E  4B75              add     r7, r5
  FFF06740  5B51              movu.b  r5, r1
  FFF06742  053E5B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06746  B165              movu.b  4[r6], r5
  FFF06748  4B75              add     r7, r5
  FFF0674A  5B51              movu.b  r5, r1
  FFF0674C  05345B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06750  B169              movu.b  5[r6], r1
  FFF06752  4B71              add     r7, r1
  FFF06754  5B11              movu.b  r1, r1
  FFF06756  052A5B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
loc_FFF0675A:
  ; XREF IN: 0xFFF06705(Code_Near_Jump)
  FFF0675A  FB6270040000      mov.l   #byte_470, r6  ; XREF OUT: 0x00000470:byte_470
  FFF06760  B069              movu.b  1[r6], r1
  FFF06762  051E5B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06766  B0E1              movu.b  2[r6], r1
  FFF06768  05185B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF0676C  B0E9              movu.b  3[r6], r1
  FFF0676E  05125B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06772  5865              movu.b  [r6], r5
  FFF06774  FB4258DCF9FF      mov.l   #a0123456789abcd_2, r4; "0123456789ABCDEF"  ; XREF OUT: 0xFFF9DC58:a0123456789abcd_2
  FFF0677A  64F5              and     #0Fh, r5
  FFF0677C  4B54              add     r5, r4
  FFF0677E  5841              movu.b  [r4], r1
  FFF06780  05005B0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06784  058DEC03          bsr.a   sub_FFF45411  ; XREF OUT: 0xFFF45411:sub_FFF45411
  FFF06788  EF12              mov.l   r1, r2
  FFF0678A  EF01              mov.l   sp, r1
  FFF0678C  6643              mov.l   #4, r3
  FFF0678E  05444501          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF06792  5801              movu.b  8+var_8[sp], r1
  FFF06794  05EC5A0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06798  B009              movu.b  8+var_7[sp], r1
  FFF0679A  05E65A0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF0679E  B081              movu.b  8+var_6[sp], r1
  FFF067A0  05E05A0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF067A4  B089              movu.b  8+var_5[sp], r1
  FFF067A6  05DA5A0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF067AA  B101              movu.b  8+var_4[sp], r1
  FFF067AC  05D45A0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF067B0  B109              movu.b  8+var_3[sp], r1
  FFF067B2  05CE5A0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF067B6  B181              movu.b  8+var_2[sp], r1
  FFF067B8  05C85A0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF067BC  B189              movu.b  8+var_1[sp], r1
  FFF067BE  05C25A0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF067C2  3F6704            rtsd    #10h, r6-r7
