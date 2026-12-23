; ============================================================================
; Function: sub_FFF60606
; Address:  0xFFF60606 - 0xFFF60729 (size=291 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF60C97 (sub_FFF60775) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1AF4C (sub_FFF1AF4C) [Code_Near_Call]
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF5D1E4 (sub_FFF5D1E4) [Code_Near_Call]
; ============================================================================

sub_FFF60606:
  ; XREF IN: 0xFFF60C97(Code_Near_Call)
  FFF60606  6E6A              pushm   r6-r10
  FFF60608  6040              sub     #4, sp
  FFF6060A  EF27              mov.l   r2, r7
  FFF6060C  A8B2              mov.l   8[r3], r2
  FFF6060E  EF38              mov.l   r3, r8
  FFF60610  EF16              mov.l   r1, r6
  FFF60612  FB1290EFF9FF      mov.l   #unk_FFF9EF90, r1  ; XREF OUT: 0xFFF9EF90:unk_FFF9EF90
  FFF60618  FB36FF            mov.l   #-1, r3
  FFF6061B  EF49              mov.l   r4, r9
  FFF6061D  7F83              scmpu
  FFF6061F  3A0701            beq.w   loc_FFF60726  ; XREF OUT: 0xFFF60726:loc_FFF60726
  FFF60622  ED8202            mov.l   8[r8], r2
  FFF60625  FB1292EFF9FF      mov.l   #unk_FFF9EF92, r1  ; XREF OUT: 0xFFF9EF92:unk_FFF9EF92
  FFF6062B  FB36FF            mov.l   #-1, r3
  FFF6062E  7F83              scmpu
  FFF60630  3AF600            beq.w   loc_FFF60726  ; XREF OUT: 0xFFF60726:loc_FFF60726
  FFF60633  ED0A0B            mov.l   4+arg_10[sp], r10
  FFF60636  ECA3              mov.l   [r10], r3
  FFF60638  4763              cmp     r6, r3
  FFF6063A  2905              blt.b   loc_FFF6063F  ; XREF OUT: 0xFFF6063F:loc_FFF6063F
  FFF6063C  38EA00            bra.w   loc_FFF60726  ; XREF OUT: 0xFFF60726:loc_FFF60726
loc_FFF6063F:
  ; XREF IN: 0xFFF6063A(Code_Near_Jump)
  FFF6063F  AB05              mov.l   4+arg_14[sp], r5
  FFF60641  5854              movu.b  [r5], r4
  FFF60643  5B75              movu.b  r7, r5
  FFF60645  4754              cmp     r5, r4
  FFF60647  3BDB00            bne.w   loc_FFF60722  ; XREF OUT: 0xFFF60722:loc_FFF60722
  FFF6064A  6C33              shll    #3, r3
  FFF6064C  ED0F08            mov.l   4+arg_4[sp], r15
  FFF6064F  4B93              add     r9, r3
  FFF60651  E0F3              mov.l   [r15], [r3]
  FFF60653  AA83              mov.l   4+arg_C[sp], r3
  FFF60655  EC35              mov.l   [r3], r5
  FFF60657  6185              cmp     #8, r5
  FFF60659  15                beq.s   loc_FFF6065E  ; XREF OUT: 0xFFF6065E:loc_FFF6065E
  FFF6065A  6195              cmp     #9, r5
  FFF6065C  216D              bne.b   loc_FFF606C9  ; XREF OUT: 0xFFF606C9:loc_FFF606C9
loc_FFF6065E:
  ; XREF IN: 0xFFF60659(Code_Near_Jump)
  FFF6065E  6606              mov.l   #0, r6
  FFF60660  6195              cmp     #9, r5
  FFF60662  210C              bne.b   loc_FFF6066E  ; XREF OUT: 0xFFF6066E:loc_FFF6066E
  FFF60664  AB0C              mov.l   4+arg_18[sp], r4
  FFF60666  B241              movu.b  8[r4], r1
  FFF60668  05E4A8FB          bsr.a   sub_FFF1AF4C  ; XREF OUT: 0xFFF1AF4C:sub_FFF1AF4C
  FFF6066C  EF16              mov.l   r1, r6
loc_FFF6066E:
  ; XREF IN: 0xFFF60662(Code_Near_Jump)
  FFF6066E  AB09              mov.l   4+arg_18[sp], r1
  FFF60670  6682              mov.l   #8, r2
  FFF60672  05FEA7FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF60676  6101              cmp     #0, r1
  FFF60678  2051              beq.b   loc_FFF606C9  ; XREF OUT: 0xFFF606C9:loc_FFF606C9
  FFF6067A  AB0C              mov.l   4+arg_18[sp], r4
  FFF6067C  5845              movu.b  [r4], r5
  FFF6067E  755532            cmp     #32h, r5 ; '2'
  FFF60681  2148              bne.b   loc_FFF606C9  ; XREF OUT: 0xFFF606C9:loc_FFF606C9
  FFF60683  B04D              movu.b  1[r4], r5
  FFF60685  755530            cmp     #30h, r5 ; '0'
  FFF60688  2141              bne.b   loc_FFF606C9  ; XREF OUT: 0xFFF606C9:loc_FFF606C9
  FFF6068A  AA83              mov.l   4+arg_C[sp], r3
  FFF6068C  EC35              mov.l   [r3], r5
  FFF6068E  6195              cmp     #9, r5
  FFF60690  210C              bne.b   loc_FFF6069C  ; XREF OUT: 0xFFF6069C:loc_FFF6069C
  FFF60692  755641            cmp     #41h, r6 ; 'A'
  FFF60695  2934              blt.b   loc_FFF606C9  ; XREF OUT: 0xFFF606C9:loc_FFF606C9
  FFF60697  75565A            cmp     #5Ah, r6 ; 'Z'
  FFF6069A  2A2F              bgt.b   loc_FFF606C9  ; XREF OUT: 0xFFF606C9:loc_FFF606C9
loc_FFF6069C:
  ; XREF IN: 0xFFF60690(Code_Near_Jump)
  FFF6069C  EF01              mov.l   sp, r1
  FFF6069E  6683              mov.l   #8, r3
  FFF606A0  EF42              mov.l   r4, r2
  FFF606A2  0518A8FB          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF606A6  6106              cmp     #0, r6
  FFF606A8  14                beq.s   loc_FFF606AC  ; XREF OUT: 0xFFF606AC:loc_FFF606AC
  FFF606A9  7166C0            add     #-40h, r6, r6
loc_FFF606AC:
  ; XREF IN: 0xFFF606A8(Code_Near_Jump)
  FFF606AC  A98C              mov.l   4+arg_0[sp], r4
  FFF606AE  EC45              mov.l   [r4], r5
  FFF606B0  068405            cmp     [sp].l, r5
  FFF606B3  210D              bne.b   loc_FFF606C0  ; XREF OUT: 0xFFF606C0:loc_FFF606C0
  FFF606B5  AB84              mov.l   4+arg_1C[sp], r4
  FFF606B7  5B66              movu.b  r6, r6
  FFF606B9  5845              movu.b  [r4], r5
  FFF606BB  FC1365            max     r6, r5
  FFF606BE  C345              mov.b   r5, [r4]
loc_FFF606C0:
  ; XREF IN: 0xFFF606B3(Code_Near_Jump)
  FFF606C0  EC03              mov.l   4+var_4[sp], r3
  FFF606C2  5B66              movu.b  r6, r6
  FFF606C4  6C83              shll    #8, r3
  FFF606C6  4B63              add     r6, r3
  FFF606C8  0C                bra.s   loc_FFF606CC  ; XREF OUT: 0xFFF606CC:loc_FFF606CC
loc_FFF606C9:
  ; XREF IN: 0xFFF6065C(Code_Near_Jump), 0xFFF60678(Code_Near_Jump), 0xFFF60681(Code_Near_Jump), 0xFFF60688(Code_Near_Jump), 0xFFF60695(Code_Near_Jump), 0xFFF6069A(Code_Near_Jump)
  FFF606C9  FB36FF            mov.l   #-1, r3
loc_FFF606CC:
  ; XREF IN: 0xFFF606C8(Code_Near_Jump)
  FFF606CC  E303              mov.l   r3, 4+var_4[sp]
  FFF606CE  ECA4              mov.l   [r10], r4
  FFF606D0  6249              add     #4, r9
  FFF606D2  6C34              shll    #3, r4
  FFF606D4  4B49              add     r4, r9
  FFF606D6  E393              mov.l   r3, [r9]
  FFF606D8  FBF298140000      mov.l   #byte_1498, r15  ; XREF OUT: 0x00001498:byte_1498
  FFF606DE  ECF4              mov.l   [r15], r4
  FFF606E0  5C45              movu.w  [r4], r5
  FFF606E2  7705FFFF00        cmp     #0FFFFh, r5
  FFF606E7  2128              bne.b   loc_FFF6070F  ; XREF OUT: 0xFFF6070F:loc_FFF6070F
  FFF606E9  AB0A              mov.l   4+arg_18[sp], r2
  FFF606EB  FB1227160100      mov.l   #byte_11627, r1  ; XREF OUT: 0x00011627:byte_11627
  FFF606F1  FB36FF            mov.l   #-1, r3
  FFF606F4  7F83              scmpu
  FFF606F6  2119              bne.b   loc_FFF6070F  ; XREF OUT: 0xFFF6070F:loc_FFF6070F
  FFF606F8  FBF298140000      mov.l   #byte_1498, r15  ; XREF OUT: 0x00001498:byte_1498
  FFF606FE  ECA5              mov.l   [r10], r5
  FFF60700  ECF4              mov.l   [r15], r4
  FFF60702  ED0F08            mov.l   4+arg_4[sp], r15
  FFF60705  D345              mov.w   r5, [r4]
  FFF60707  FB429C140000      mov.l   #byte_149C, r4  ; XREF OUT: 0x0000149C:byte_149C
  FFF6070D  E0F4              mov.l   [r15], [r4]
loc_FFF6070F:
  ; XREF IN: 0xFFF606E7(Code_Near_Jump), 0xFFF606F6(Code_Near_Jump)
  FFF6070F  AA0D              mov.l   4+arg_8[sp], r5
  FFF60711  59820D            movu.b  0Dh[r8], r2
  FFF60714  EC53              mov.l   [r5], r3
  FFF60716  ED8102            mov.l   8[r8], r1
  FFF60719  39CBCA            bsr.w   sub_FFF5D1E4  ; XREF OUT: 0xFFF5D1E4:sub_FFF5D1E4
  FFF6071C  AA0D              mov.l   4+arg_8[sp], r5
  FFF6071E  E351              mov.l   r1, [r5]
  FFF60720  ECA3              mov.l   [r10], r3
loc_FFF60722:
  ; XREF IN: 0xFFF60647(Code_Near_Jump)
  FFF60722  6213              add     #1, r3
  FFF60724  E3A3              mov.l   r3, [r10]
loc_FFF60726:
  ; XREF IN: 0xFFF6061F(Code_Near_Jump), 0xFFF60630(Code_Near_Jump), 0xFFF6063C(Code_Near_Jump)
  FFF60726  3F6A06            rtsd    #18h, r6-r10
