; ============================================================================
; Function: sub_FFF24968
; Address:  0xFFF24968 - 0xFFF249CA (size=98 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF24801 (sub_FFF247C8) [Code_Near_Jump]
;   <- 0xFFF24909 (sub_FFF24804) [Code_Near_Call]
;   <- 0xFFF24950 (sub_FFF24930) [Code_Near_Call]
;   <- 0xFFF24966 (sub_FFF247A4) [Code_Near_Jump]
; ============================================================================

sub_FFF24968:
  ; XREF IN: 0xFFF24801(Code_Near_Jump), 0xFFF24909(Code_Near_Call), 0xFFF24950(Code_Near_Call)
  FFF24968  7EA6              push.l  r6
  FFF2496A  EF15              mov.l   r1, r5
  FFF2496C  FDA814            shar    #8, r1, r4
  FFF2496F  FB123BAB0000      mov.l   #byte_AB3B, r1  ; XREF OUT: 0x0000AB3B:byte_AB3B
  FFF24975  FD2014            mov.b   r4, [r1+]
  FFF24978  5F36              movu.w  r3, r6
  FFF2497A  FD2015            mov.b   r5, [r1+]
  FFF2497D  EF63              mov.l   r6, r3
  FFF2497F  7F8F              smovf
  FFF24981  6226              add     #2, r6
  FFF24983  FB421A340000      mov.l   #byte_341A, r4  ; XREF OUT: 0x0000341A:byte_341A
  FFF24989  D346              mov.w   r6, [r4]
  FFF2498B  7EB6              pop     r6
loc_FFF2498D:
  ; XREF IN: 0xFFF24966(Code_Near_Jump)
  FFF2498D  FB421C340000      mov.l   #byte_341C, r4  ; XREF OUT: 0x0000341C:byte_341C
  FFF24993  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF24999  F84500            mov.w   #0, [r4]
  FFF2499C  F051              bset    #1, [r5].b
  FFF2499E  7FB8              clrpsw  i
loc_FFF249A0:
  ; XREF IN: 0xFFF249A5(Code_Near_Jump)
  FFF249A0  FD6A05            mvfc    psw, r5
  FFF249A3  7D05              btst    #10h, r5
  FFF249A5  21FB              bne.b   loc_FFF249A0  ; XREF OUT: 0xFFF249A0:loc_FFF249A0
  FFF249A7  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF249AC  FB4E488208        mov.l   #SCI1_BASE, r4  ; XREF OUT: 0x00088248:SCI1_BASE
  FFF249B1  F158DC            bclr    #0, 0DCh[r5].b
  FFF249B4  F2541B02          bset    #4, 21Bh[r5].b
  FFF249B8  F14702            bset    #7, 2[r4].b
  FFF249BB  3C43FE            mov.b   #-2, 3[r4]
  FFF249BE  FB42F6AE0000      mov.l   #byte_AEF6, r4  ; XREF OUT: 0x0000AEF6:byte_AEF6
  FFF249C4  F844FE            mov.b   #-2, [r4]
  FFF249C7  7FA8              setpsw  i
  FFF249C9  02                rts
