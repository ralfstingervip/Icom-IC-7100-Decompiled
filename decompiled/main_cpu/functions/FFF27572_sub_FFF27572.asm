; ============================================================================
; Function: sub_FFF27572
; Address:  0xFFF27572 - 0xFFF2769F (size=301 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
; Strings referenced (8):
;   0xFFF9E89C: 'RT1:'
;   0xFFF9E8A1: 'RT2:'
;   0xFFF9E8A6: 'RT3:'
;   0xFFF9E8AB: 'RT4:'
;   0xFFF9E8B0: 'RT5:'
;   0xFFF9E8B5: 'RT6:'
;   0xFFF9E8BA: 'RT7:'
;   0xFFF9E8BF: 'RT8:'
; ============================================================================

sub_FFF27572:
  ; XREF IN: 0xFFF84958(Data_Offset)
  FFF27572  6E6A              pushm   r6-r10
  FFF27574  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2757A  F5470E            btst    #7, 0Eh[r4].b
  FFF2757D  FCDB42            scgeu.l r4
  FFF27580  FB6202B30000      mov.l   #byte_B302, r6  ; XREF OUT: 0x0000B302:byte_B302
  FFF27586  EF49              mov.l   r4, r9
  FFF27588  716A04            add     #4, r6, r10
  FFF2758B  6648              mov.l   #4, r8
  FFF2758D  6607              mov.l   #0, r7
loc_FFF2758F:
  ; XREF IN: 0xFFF275A9(Code_Near_Jump)
  FFF2758F  FF2167            add     r6, r7, r1
  FFF27592  6643              mov.l   #4, r3
  FFF27594  754220            mov.l   #20h, r2 ; ' '
  FFF27597  7F88              sstr.b
  FFF27599  FF21A7            add     r10, r7, r1
  FFF2759C  754346            mov.l   #46h, r3 ; 'F'
  FFF2759F  754220            mov.l   #20h, r2 ; ' '
  FFF275A2  7F88              sstr.b
  FFF275A4  71774A            add     #4Ah, r7, r7 ; 'J'
  FFF275A7  6018              sub     #1, r8
  FFF275A9  21E6              bne.b   loc_FFF2758F  ; XREF OUT: 0xFFF2758F:loc_FFF2758F
  FFF275AB  6109              cmp     #0, r9
  FFF275AD  200C              beq.b   loc_FFF275B9  ; XREF OUT: 0xFFF275B9:loc_FFF275B9
  FFF275AF  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF275B5  F9549D02          mov.b   #2, 9Dh[r5]
loc_FFF275B9:
  ; XREF IN: 0xFFF275AD(Code_Near_Jump)
  FFF275B9  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF275BF  F55640            btst    #6, 40h[r5].b
  FFF275C2  216E              bne.b   loc_FFF27630  ; XREF OUT: 0xFFF27630:loc_FFF27630
  FFF275C4  FB229CE8F9FF      mov.l   #aRt1, r2; "RT1:"  ; XREF OUT: 0xFFF9E89C:aRt1
  FFF275CA  EF61              mov.l   r6, r1
  FFF275CC  053B35FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF275D0  FB22A1E8F9FF      mov.l   #aRt2, r2; "RT2:"  ; XREF OUT: 0xFFF9E8A1:aRt2
  FFF275D6  71614A            add     #4Ah, r6, r1 ; 'J'
  FFF275D9  052E35FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF275DD  FB22A6E8F9FF      mov.l   #aRt3, r2; "RT3:"  ; XREF OUT: 0xFFF9E8A6:aRt3
  FFF275E3  72619400          add     #94h, r6, r1
  FFF275E7  052035FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF275EB  FB22ABE8F9FF      mov.l   #aRt4, r2; "RT4:"  ; XREF OUT: 0xFFF9E8AB:aRt4
  FFF275F1  7261DE00          add     #0DEh, r6, r1
  FFF275F5  FB728ED10000      mov.l   #byte_D18E, r7  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF275FB  050C35FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF275FF  EFA1              mov.l   r10, r1
  FFF27601  EF72              mov.l   r7, r2
  FFF27603  754346            mov.l   #46h, r3 ; 'F'
  FFF27606  7F8F              smovf
  FFF27608  71614E            add     #4Eh, r6, r1 ; 'N'
  FFF2760B  717246            add     #46h, r7, r2 ; 'F'
  FFF2760E  754346            mov.l   #46h, r3 ; 'F'
  FFF27611  7F8F              smovf
  FFF27613  72619800          add     #98h, r6, r1
  FFF27617  72728C00          add     #8Ch, r7, r2
  FFF2761B  754346            mov.l   #46h, r3 ; 'F'
  FFF2761E  7F8F              smovf
  FFF27620  7261E200          add     #0E2h, r6, r1
  FFF27624  7272D200          add     #0D2h, r7, r2
  FFF27628  754346            mov.l   #46h, r3 ; 'F'
  FFF2762B  7F8F              smovf
  FFF2762D  3F6A05            rtsd    #14h, r6-r10
loc_FFF27630:
  ; XREF IN: 0xFFF275C2(Code_Near_Jump)
  FFF27630  FB22B0E8F9FF      mov.l   #aRt5, r2; "RT5:"  ; XREF OUT: 0xFFF9E8B0:aRt5
  FFF27636  EF61              mov.l   r6, r1
  FFF27638  05CF34FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF2763C  FB22B5E8F9FF      mov.l   #aRt6, r2; "RT6:"  ; XREF OUT: 0xFFF9E8B5:aRt6
  FFF27642  71614A            add     #4Ah, r6, r1 ; 'J'
  FFF27645  05C234FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF27649  FB22BAE8F9FF      mov.l   #aRt7, r2; "RT7:"  ; XREF OUT: 0xFFF9E8BA:aRt7
  FFF2764F  72619400          add     #94h, r6, r1
  FFF27653  05B434FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF27657  FB22BFE8F9FF      mov.l   #aRt8, r2; "RT8:"  ; XREF OUT: 0xFFF9E8BF:aRt8
  FFF2765D  7261DE00          add     #0DEh, r6, r1
  FFF27661  FB728ED10000      mov.l   #byte_D18E, r7  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF27667  05A034FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF2766B  EFA1              mov.l   r10, r1
  FFF2766D  72721801          add     #118h, r7, r2
  FFF27671  754346            mov.l   #46h, r3 ; 'F'
  FFF27674  7F8F              smovf
  FFF27676  71614E            add     #4Eh, r6, r1 ; 'N'
  FFF27679  72725E01          add     #15Eh, r7, r2
  FFF2767D  754346            mov.l   #46h, r3 ; 'F'
  FFF27680  7F8F              smovf
  FFF27682  72619800          add     #98h, r6, r1
  FFF27686  7272A401          add     #1A4h, r7, r2
  FFF2768A  754346            mov.l   #46h, r3 ; 'F'
  FFF2768D  7F8F              smovf
  FFF2768F  7261E200          add     #0E2h, r6, r1
  FFF27693  7272EA01          add     #1EAh, r7, r2
  FFF27697  754346            mov.l   #46h, r3 ; 'F'
  FFF2769A  7F8F              smovf
  FFF2769C  3F6A05            rtsd    #14h, r6-r10
