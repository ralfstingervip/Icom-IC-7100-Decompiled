; ============================================================================
; Function: sub_FFF641EA
; Address:  0xFFF641EA - 0xFFF6438C (size=418 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63E16 (sub_FFF63D4F) [Code_Near_Call]
; Callees (18):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF61566 (sub_FFF61566) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
;   -> 0xFFF5E2C9 (sub_FFF5E2C9) [Code_Near_Call]
;   -> 0xFFF643E3 (sub_FFF643E3) [Code_Near_Call]
;   -> 0xFFF6266F (sub_FFF6266F) [Code_Near_Call]
;   -> 0xFFF6276A (sub_FFF6276A) [Code_Near_Call]
;   -> 0xFFF6171E (sub_FFF6171E) [Code_Near_Call]
;   -> 0xFFF61606 (sub_FFF61606) [Code_Near_Call]
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF61E86 (sub_FFF61E86) [Code_Near_Call]
;   -> 0xFFF62578 (sub_FFF62578) [Code_Near_Call]
;   -> 0xFFF62F42 (sub_FFF62F42) [Code_Near_Call]
;   -> 0xFFF643D1 (sub_FFF643D1) [Code_Near_Call]
;   -> 0xFFF62F32 (sub_FFF62F32) [Code_Near_Call]
;   -> 0xFFF62F5B (sub_FFF62F5B) [Code_Near_Call]
;   -> 0xFFF62870 (sub_FFF62870) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CEF3: 'C:\\IC-7100\\VoiceTx\\voicetx1.wav'
; ============================================================================

sub_FFF641EA:
  ; XREF IN: 0xFFF63E16(Code_Near_Call)
  FFF641EA  6E6B              pushm   r6-r11
  FFF641EC  7200F8FE          add     #-108h, sp, sp
  FFF641F0  FB82D0190000      mov.l   #byte_19D0, r8  ; XREF OUT: 0x000019D0:byte_19D0
  FFF641F6  EF19              mov.l   r1, r9
  FFF641F8  EF81              mov.l   r8, r1
  FFF641FA  EF2A              mov.l   r2, r10
  FFF641FC  05FE8BFF          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF64200  FBB20E1A0100      mov.l   #byte_11A0E, r11  ; XREF OUT: 0x00011A0E:byte_11A0E
  FFF64206  58B3              movu.b  [r11], r3
  FFF64208  FB72F3CEF9FF      mov.l   #aCIc7100Voicetx, r7; "C:\\IC-7100\\VoiceTx\\voicetx1.wav"  ; XREF OUT: 0xFFF9CEF3:aCIc7100Voicetx
  FFF6420E  FDC536            shll    #5, r3, r6
  FFF64211  4B76              add     r7, r6
  FFF64213  EF84              mov.l   r8, r4
  FFF64215  6622              mov.l   #2, r2
  FFF64217  EF93              mov.l   r9, r3
  FFF64219  EF61              mov.l   r6, r1
  FFF6421B  054BD3FF          bsr.a   sub_FFF61566  ; XREF OUT: 0xFFF61566:sub_FFF61566
  FFF6421F  754246            mov.l   #46h, r2 ; 'F'
  FFF64222  39F5E5            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF64225  C3A1              mov.b   r1, [r10]
  FFF64227  7501F8            cmp     #-8, r1
  FFF6422A  2127              bne.b   loc_FFF64251  ; XREF OUT: 0xFFF64251:loc_FFF64251
  FFF6422C  EF61              mov.l   r6, r1
  FFF6422E  059BA0FF          bsr.a   sub_FFF5E2C9  ; XREF OUT: 0xFFF5E2C9:sub_FFF5E2C9
  FFF64232  C3A1              mov.b   r1, [r10]
  FFF64234  6101              cmp     #0, r1
  FFF64236  211B              bne.b   loc_FFF64251  ; XREF OUT: 0xFFF64251:loc_FFF64251
  FFF64238  58B3              movu.b  [r11], r3
  FFF6423A  EF84              mov.l   r8, r4
  FFF6423C  FDC531            shll    #5, r3, r1
  FFF6423F  4B71              add     r7, r1
  FFF64241  6622              mov.l   #2, r2
  FFF64243  EF93              mov.l   r9, r3
  FFF64245  0521D3FF          bsr.a   sub_FFF61566  ; XREF OUT: 0xFFF61566:sub_FFF61566
  FFF64249  754246            mov.l   #46h, r2 ; 'F'
  FFF6424C  39CBE5            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF6424F  C3A1              mov.b   r1, [r10]
loc_FFF64251:
  ; XREF IN: 0xFFF6422A(Code_Near_Jump), 0xFFF64236(Code_Near_Jump)
  FFF64251  6101              cmp     #0, r1
  FFF64253  3B3601            bne.w   loc_FFF64389  ; XREF OUT: 0xFFF64389:loc_FFF64389
  FFF64256  EC91              mov.l   [r9], r1
  FFF64258  EF02              mov.l   sp, r2
  FFF6425A  6684              mov.l   #8, r4
  FFF6425C  6603              mov.l   #0, r3
  FFF6425E  398501            bsr.w   sub_FFF643E3  ; XREF OUT: 0xFFF643E3:sub_FFF643E3
  FFF64261  C3A1              mov.b   r1, [r10]
  FFF64263  710104            add     #108h+var_104, sp, r1
  FFF64266  3909E4            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF64269  EC93              mov.l   [r9], r3
  FFF6426B  EF18              mov.l   r1, r8
  FFF6426D  7201F000          add     #108h+var_18, sp, r1
  FFF64271  6604              mov.l   #0, r4
  FFF64273  6622              mov.l   #2, r2
  FFF64275  39F5E4            bsr.w   sub_FFF6276A  ; XREF OUT: 0xFFF6276A:sub_FFF6276A
  FFF64278  6101              cmp     #0, r1
  FFF6427A  2021              beq.b   loc_FFF6429B  ; XREF OUT: 0xFFF6429B:loc_FFF6429B
  FFF6427C  ED023C            mov.l   108h+var_18[sp], r2
  FFF6427F  EC91              mov.l   [r9], r1
  FFF64281  6042              sub     #4, r2
  FFF64283  059BD4FF          bsr.a   sub_FFF6171E  ; XREF OUT: 0xFFF6171E:sub_FFF6171E
  FFF64287  754246            mov.l   #46h, r2 ; 'F'
  FFF6428A  398DE5            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF6428D  C3A1              mov.b   r1, [r10]
  FFF6428F  6101              cmp     #0, r1
  FFF64291  3BF800            bne.w   loc_FFF64389  ; XREF OUT: 0xFFF64389:loc_FFF64389
  FFF64294  ED043D            mov.l   108h+var_14[sp], r4
  FFF64297  6284              add     #8, r4
  FFF64299  4348              sub     r4, r8
loc_FFF6429B:
  ; XREF IN: 0xFFF6427A(Code_Near_Jump)
  FFF6429B  EC91              mov.l   [r9], r1
  FFF6429D  7204F800          add     #108h+var_10, sp, r4
  FFF642A1  6623              mov.l   #2, r3
  FFF642A3  6602              mov.l   #0, r2
  FFF642A5  0561D3FF          bsr.a   sub_FFF61606  ; XREF OUT: 0xFFF61606:sub_FFF61606
  FFF642A9  754246            mov.l   #46h, r2 ; 'F'
  FFF642AC  396BE5            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF642AF  C3A1              mov.b   r1, [r10]
  FFF642B1  6101              cmp     #0, r1
  FFF642B3  3BD600            bne.w   loc_FFF64389  ; XREF OUT: 0xFFF64389:loc_FFF64389
  FFF642B6  7201FC00          add     #108h+var_C, sp, r1
  FFF642BA  052053FD          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF642BE  6637              mov.l   #3, r7
  FFF642C0  7206FC00          add     #108h+var_C, sp, r6
loc_FFF642C4:
  ; XREF IN: 0xFFF642CF(Code_Near_Jump)
  FFF642C4  5861              movu.b  [r6], r1
  FFF642C6  059266FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF642CA  FD2061            mov.b   r1, [r6+]
  FFF642CD  6017              sub     #1, r7
  FFF642CF  21F5              bne.b   loc_FFF642C4  ; XREF OUT: 0xFFF642C4:loc_FFF642C4
  FFF642D1  6602              mov.l   #0, r2
  FFF642D3  7203FC00          add     #108h+var_C, sp, r3
  FFF642D7  FB12F2160100      mov.l   #byte_116F2, r1  ; XREF OUT: 0x000116F2:byte_116F2
  FFF642DD  FB720F1A0100      mov.l   #byte_11A0F, r7  ; XREF OUT: 0x00011A0F:byte_11A0F
  FFF642E3  39A3DB            bsr.w   sub_FFF61E86  ; XREF OUT: 0xFFF61E86:sub_FFF61E86
  FFF642E6  EF72              mov.l   r7, r2
  FFF642E8  EF01              mov.l   sp, r1
  FFF642EA  398EE2            bsr.w   sub_FFF62578  ; XREF OUT: 0xFFF62578:sub_FFF62578
  FFF642ED  E70141            mov.l   r1, 108h+var_4[sp]
  FFF642F0  EF16              mov.l   r1, r6
  FFF642F2  EC91              mov.l   [r9], r1
  FFF642F4  72030401          add     #108h+var_4, sp, r3
  FFF642F8  EF02              mov.l   sp, r2
  FFF642FA  3948EC            bsr.w   sub_FFF62F42  ; XREF OUT: 0xFFF62F42:sub_FFF62F42
  FFF642FD  C3A1              mov.b   r1, [r10]
  FFF642FF  6101              cmp     #0, r1
  FFF64301  3B8800            bne.w   loc_FFF64389  ; XREF OUT: 0xFFF64389:loc_FFF64389
  FFF64304  ED0441            mov.l   108h+var_4[sp], r4
  FFF64307  4746              cmp     r4, r6
  FFF64309  202A              beq.b   loc_FFF64333  ; XREF OUT: 0xFFF64333:loc_FFF64333
  FFF6430B  ED023E            mov.l   108h+var_10[sp], r2
  FFF6430E  FF0546            sub     r4, r6, r5
  FFF64311  4352              sub     r5, r2
  FFF64313  E7023E            mov.l   r2, 108h+var_10[sp]
  FFF64316  EC91              mov.l   [r9], r1
  FFF64318  39B900            bsr.w   sub_FFF643D1  ; XREF OUT: 0xFFF643D1:sub_FFF643D1
  FFF6431B  C3A1              mov.b   r1, [r10]
  FFF6431D  6101              cmp     #0, r1
  FFF6431F  216A              bne.b   loc_FFF64389  ; XREF OUT: 0xFFF64389:loc_FFF64389
  FFF64321  E70641            mov.l   r6, 108h+var_4[sp]
  FFF64324  EC91              mov.l   [r9], r1
  FFF64326  EF63              mov.l   r6, r3
  FFF64328  EF02              mov.l   sp, r2
  FFF6432A  3908EC            bsr.w   sub_FFF62F32  ; XREF OUT: 0xFFF62F32:sub_FFF62F32
  FFF6432D  C3A1              mov.b   r1, [r10]
  FFF6432F  6101              cmp     #0, r1
  FFF64331  2158              bne.b   loc_FFF64389  ; XREF OUT: 0xFFF64389:loc_FFF64389
loc_FFF64333:
  ; XREF IN: 0xFFF64309(Code_Near_Jump)
  FFF64333  06890841          add     108h+var_4[sp].l, r8
  FFF64337  FD8885            shlr    #8, r8, r5
  FFF6433A  C308              mov.b   r8, 108h+var_108[sp]
  FFF6433C  800D              mov.b   r5, 108h+var_107[sp]
  FFF6433E  FD9085            shlr    #10h, r8, r5
  FFF64341  6988              shlr    #18h, r8
  FFF64343  8085              mov.b   r5, 108h+var_106[sp]
  FFF64345  C70803            mov.b   r8, 108h+var_105[sp]
  FFF64348  EC91              mov.l   [r9], r1
  FFF6434A  6644              mov.l   #4, r4
  FFF6434C  EF02              mov.l   sp, r2
  FFF6434E  EF43              mov.l   r4, r3
  FFF64350  390BEC            bsr.w   sub_FFF62F5B  ; XREF OUT: 0xFFF62F5B:sub_FFF62F5B
  FFF64353  C3A1              mov.b   r1, [r10]
  FFF64355  6101              cmp     #0, r1
  FFF64357  2132              bne.b   loc_FFF64389  ; XREF OUT: 0xFFF64389:loc_FFF64389
  FFF64359  EC91              mov.l   [r9], r1
  FFF6435B  6602              mov.l   #0, r2
  FFF6435D  3913E5            bsr.w   sub_FFF62870  ; XREF OUT: 0xFFF62870:sub_FFF62870
  FFF64360  C3A1              mov.b   r1, [r10]
  FFF64362  58B5              movu.b  [r11], r5
  FFF64364  FB12A9170000      mov.l   #byte_17A9, r1  ; XREF OUT: 0x000017A9:byte_17A9
  FFF6436A  751518            mul     #18h, r5
  FFF6436D  4B51              add     r5, r1
  FFF6436F  EF72              mov.l   r7, r2
  FFF64371  FB36FF            mov.l   #-1, r3
  FFF64374  7F87              smovu
  FFF64376  6614              mov.l   #1, r4
  FFF64378  58B5              movu.b  [r11], r5
  FFF6437A  FBF2A8170000      mov.l   #byte_17A8, r15  ; XREF OUT: 0x000017A8:byte_17A8
  FFF64380  751518            mul     #18h, r5
  FFF64383  FE05F4            mov.b   r4, [r5, r15]
  FFF64386  3F6B48            rtsd    #120h, r6-r11
loc_FFF64389:
  ; XREF IN: 0xFFF64253(Code_Near_Jump), 0xFFF64291(Code_Near_Jump), 0xFFF642B3(Code_Near_Jump), 0xFFF64301(Code_Near_Jump), 0xFFF6431F(Code_Near_Jump), 0xFFF64331(Code_Near_Jump), 0xFFF64357(Code_Near_Jump)
  FFF64389  3F6B48            rtsd    #120h, r6-r11
