; ============================================================================
; Function: sub_FFF3A7FA
; Address:  0xFFF3A7FA - 0xFFF3A888 (size=142 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3A688 (sub_FFF3A59C) [Code_Near_Call]
;   <- 0xFFF3A77E (sub_FFF3A690) [Code_Near_Call]
;   <- 0xFFF3A7D5 (sub_FFF3A786) [Code_Near_Call]
;   <- 0xFFF3A7F4 (sub_FFF3A7DD) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF19602 (sub_FFF19602) [Code_Near_Call]
;   -> 0xFFF34CA3 (sub_FFF34CA3) [Code_Near_Call]
; ============================================================================

sub_FFF3A7FA:
  ; XREF IN: 0xFFF3A688(Code_Near_Call), 0xFFF3A77E(Code_Near_Call), 0xFFF3A7D5(Code_Near_Call), 0xFFF3A7F4(Code_Near_Call)
  FFF3A7FA  6E68              pushm   r6-r8
  FFF3A7FC  5B11              movu.b  r1, r1
  FFF3A7FE  FB7231CAF9FF      mov.l   #unk_FFF9CA31, r7  ; XREF OUT: 0xFFF9CA31:unk_FFF9CA31
  FFF3A804  6C21              shll    #2, r1
  FFF3A806  4B17              add     r1, r7
  FFF3A808  FB421FD90000      mov.l   #byte_D91F, r4  ; XREF OUT: 0x0000D91F:byte_D91F
  FFF3A80E  EF28              mov.l   r2, r8
  FFF3A810  F04F              bclr    #7, [r4].b
  FFF3A812  F477              btst    #7, [r7].b
  FFF3A814  2037              beq.b   loc_FFF3A84B  ; XREF OUT: 0xFFF3A84B:loc_FFF3A84B
  FFF3A816  F047              bset    #7, [r4].b
  FFF3A818  FB2288080000      mov.l   #byte_888, r2  ; XREF OUT: 0x00000888:byte_888
  FFF3A81E  3C2800            mov.b   #0, 8[r2]
  FFF3A821  66A1              mov.l   #0Ah, r1
  FFF3A823  05DFEDFD          bsr.a   sub_FFF19602  ; XREF OUT: 0xFFF19602:sub_FFF19602
  FFF3A827  FB4238AA0000      mov.l   #byte_AA38, r4  ; XREF OUT: 0x0000AA38:byte_AA38
  FFF3A82D  F84401            mov.b   #1, [r4]
  FFF3A830  0573A4FF          bsr.a   sub_FFF34CA3  ; XREF OUT: 0xFFF34CA3:sub_FFF34CA3
  FFF3A834  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF3A83A  5845              movu.b  [r4], r5
  FFF3A83C  6105              cmp     #0, r5
  FFF3A83E  200D              beq.b   loc_FFF3A84B  ; XREF OUT: 0xFFF3A84B:loc_FFF3A84B
  FFF3A840  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3A846  F055              bset    #5, [r5].b
  FFF3A848  F84400            mov.b   #0, [r4]
loc_FFF3A84B:
  ; XREF IN: 0xFFF3A814(Code_Near_Jump), 0xFFF3A83E(Code_Near_Jump)
  FFF3A84B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3A851  F056              bset    #6, [r5].b
  FFF3A853  B07E              movu.b  1[r7], r6
  FFF3A855  F476              btst    #6, [r7].b
  FFF3A857  2010              beq.b   loc_FFF3A867  ; XREF OUT: 0xFFF3A867:loc_FFF3A867
  FFF3A859  5B88              movu.b  r8, r8
  FFF3A85B  6108              cmp     #0, r8
  FFF3A85D  12                beq.s   loc_FFF3A867  ; XREF OUT: 0xFFF3A867:loc_FFF3A867
  FFF3A85E  66A1              mov.l   #0Ah, r1
  FFF3A860  05A2EDFD          bsr.a   sub_FFF19602  ; XREF OUT: 0xFFF19602:sub_FFF19602
  FFF3A864  754619            mov.l   #19h, r6
loc_FFF3A867:
  ; XREF IN: 0xFFF3A857(Code_Near_Jump), 0xFFF3A85D(Code_Near_Jump)
  FFF3A867  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3A86D  5A453F01          movu.b  13Fh[r4], r5
  FFF3A871  6227              add     #2, r7
  FFF3A873  6105              cmp     #0, r5
  FFF3A875  FCDB4A            scgt.l  r4
  FFF3A878  FEC473            movu.b  [r4, r7], r3
  FFF3A87B  FB2288080000      mov.l   #byte_888, r2  ; XREF OUT: 0x00000888:byte_888
  FFF3A881  822B              mov.b   r3, 9[r2]
  FFF3A883  82A6              mov.b   r6, 0Ah[r2]
  FFF3A885  3F6803            rtsd    #0Ch, r6-r8
