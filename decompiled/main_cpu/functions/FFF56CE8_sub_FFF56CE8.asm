; ============================================================================
; Function: sub_FFF56CE8
; Address:  0xFFF56CE8 - 0xFFF56DBE (size=214 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4B8AD (sub_FFF380FB) [Code_Near_Call]
;   <- 0xFFF56C6B (sub_FFF56BF2) [Code_Near_Call]
; Callees (13):
;   -> 0xFFF4FA11 (sub_FFF4FA11) [Code_Near_Call]
;   -> 0xFFF4FA47 (sub_FFF4FA47) [Code_Near_Call]
;   -> 0xFFF4E033 (sub_FFF4E033) [Code_Near_Call]
;   -> 0xFFF4E06B (sub_FFF4E06B) [Code_Near_Call]
;   -> 0xFFF4E0A5 (sub_FFF4E0A5) [Code_Near_Call]
;   -> 0xFFF5A6CE (sub_FFF5A6CE) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF4E05E (sub_FFF4E05E) [Code_Near_Call]
;   -> 0xFFF4E096 (sub_FFF4E096) [Code_Near_Call]
;   -> 0xFFF4E0D0 (sub_FFF4E0D0) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Call]
;   -> 0xFFF3D55A (sub_FFF3D55A) [Code_Near_Call]
; ============================================================================

sub_FFF56CE8:
  ; XREF IN: 0xFFF4B8AD(Code_Near_Call), 0xFFF56C6B(Code_Near_Call)
  FFF56CE8  6E6D              pushm   r6-r13
  FFF56CEA  7100E0            add     #-20h, sp, sp
  FFF56CED  EF38              mov.l   r3, r8
  FFF56CEF  EF29              mov.l   r2, r9
  FFF56CF1  EF1B              mov.l   r1, r11
  FFF56CF3  EF47              mov.l   r4, r7
  FFF56CF5  590D44            movu.b  20h+arg_0[sp], r13
  FFF56CF8  590C45            movu.b  20h+arg_1[sp], r12
  FFF56CFB  590A46            movu.b  20h+arg_2[sp], r10
  FFF56CFE  05138DFF          bsr.a   sub_FFF4FA11  ; XREF OUT: 0xFFF4FA11:sub_FFF4FA11
  FFF56D02  E301              mov.l   r1, 20h+var_20[sp]
  FFF56D04  05438DFF          bsr.a   sub_FFF4FA47  ; XREF OUT: 0xFFF4FA47:sub_FFF4FA47
  FFF56D08  5805              movu.b  20h+var_20[sp], r5
  FFF56D0A  A009              mov.l   r1, 20h+var_1C[sp]
  FFF56D0C  6125              cmp     #2, r5
  FFF56D0E  16                beq.s   loc_FFF56D14  ; XREF OUT: 0xFFF56D14:loc_FFF56D14
  FFF56D0F  F90901FFFF        mov.w   #-1, 20h+var_1E[sp]
loc_FFF56D14:
  ; XREF IN: 0xFFF56D0E(Code_Near_Jump)
  FFF56D14  B105              movu.b  20h+var_1C[sp], r5
  FFF56D16  6125              cmp     #2, r5
  FFF56D18  16                beq.s   loc_FFF56D1E  ; XREF OUT: 0xFFF56D1E:loc_FFF56D1E
  FFF56D19  F90903FFFF        mov.w   #-1, 20h+var_1A[sp]
loc_FFF56D1E:
  ; XREF IN: 0xFFF56D18(Code_Near_Jump)
  FFF56D1E  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF56D24  5855              movu.b  [r5], r5
  FFF56D26  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF56D2C  751524            mul     #24h, r5 ; '$'
  FFF56D2F  4B54              add     r5, r4
  FFF56D31  B14D              movu.b  5[r4], r5
  FFF56D33  6606              mov.l   #0, r6
  FFF56D35  6DD5              shll    #1Dh, r5
  FFF56D37  69E5              shlr    #1Eh, r5
  FFF56D39  5B54              movu.b  r5, r4
  FFF56D3B  6104              cmp     #0, r4
  FFF56D3D  13                beq.s   loc_FFF56D40  ; XREF OUT: 0xFFF56D40:loc_FFF56D40
  FFF56D3E  6616              mov.l   #1, r6
loc_FFF56D40:
  ; XREF IN: 0xFFF56D3D(Code_Near_Jump)
  FFF56D40  710108            add     #20h+var_18, sp, r1
  FFF56D43  05F072FF          bsr.a   sub_FFF4E033  ; XREF OUT: 0xFFF4E033:sub_FFF4E033
  FFF56D47  710110            add     #20h+var_10, sp, r1
  FFF56D4A  052173FF          bsr.a   sub_FFF4E06B  ; XREF OUT: 0xFFF4E06B:sub_FFF4E06B
  FFF56D4E  710118            add     #20h+var_8, sp, r1
  FFF56D51  055473FF          bsr.a   sub_FFF4E0A5  ; XREF OUT: 0xFFF4E0A5:sub_FFF4E0A5
  FFF56D55  6040              sub     #4, sp
  FFF56D57  C30A              mov.b   r10, 24h+var_24[sp]
  FFF56D59  6040              sub     #4, sp
  FFF56D5B  C70C03            mov.b   r12, 28h+var_25[sp]
  FFF56D5E  C70D02            mov.b   r13, 28h+var_26[sp]
  FFF56D61  D307              mov.w   r7, 28h+var_28[sp]
  FFF56D63  7EA8              push.l  r8
  FFF56D65  7EA9              push.l  r9
  FFF56D67  7EAB              push.l  r11
  FFF56D69  6040              sub     #4, sp
  FFF56D6B  8086              mov.b   r6, 38h+var_36[sp]
  FFF56D6D  D1000F            mov.w   38h+var_1A[sp], 38h+var_38[sp]
  FFF56D70  BB0C              movu.w  38h+var_1E[sp], r4
  FFF56D72  710330            add     #38h+var_8, sp, r3
  FFF56D75  710228            add     #38h+var_10, sp, r2
  FFF56D78  710120            add     #38h+var_18, sp, r1
  FFF56D7B  05533900          bsr.a   sub_FFF5A6CE  ; XREF OUT: 0xFFF5A6CE:sub_FFF5A6CE
  FFF56D7F  710018            add     #18h, sp, sp
  FFF56D82  05B27BFE          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF56D86  FB62C1D50000      mov.l   #byte_D5C1, r6  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF56D8C  05867CFE          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF56D90  710208            add     #20h+var_18, sp, r2
  FFF56D93  EF61              mov.l   r6, r1
  FFF56D95  05C972FF          bsr.a   sub_FFF4E05E  ; XREF OUT: 0xFFF4E05E:sub_FFF4E05E
  FFF56D99  710210            add     #20h+var_10, sp, r2
  FFF56D9C  EF61              mov.l   r6, r1
  FFF56D9E  05F872FF          bsr.a   sub_FFF4E096  ; XREF OUT: 0xFFF4E096:sub_FFF4E096
  FFF56DA2  710218            add     #20h+var_8, sp, r2
  FFF56DA5  EF61              mov.l   r6, r1
  FFF56DA7  052973FF          bsr.a   sub_FFF4E0D0  ; XREF OUT: 0xFFF4E0D0:sub_FFF4E0D0
  FFF56DAB  055481FE          bsr.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
  FFF56DAF  590F47            movu.b  20h+arg_3[sp], r15
  FFF56DB2  610F              cmp     #0, r15
  FFF56DB4  17                beq.s   loc_FFF56DBB  ; XREF OUT: 0xFFF56DBB:loc_FFF56DBB
  FFF56DB5  EFB1              mov.l   r11, r1
  FFF56DB7  05A367FE          bsr.a   sub_FFF3D55A  ; XREF OUT: 0xFFF3D55A:sub_FFF3D55A
loc_FFF56DBB:
  ; XREF IN: 0xFFF56DB4(Code_Near_Jump)
  FFF56DBB  3F6D10            rtsd    #40h, r6-r13
