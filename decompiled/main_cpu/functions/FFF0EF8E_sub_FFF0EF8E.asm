; ============================================================================
; Function: sub_FFF0EF8E
; Address:  0xFFF0EF8E - 0xFFF0EFF6 (size=104 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0EABA (sub_FFF0EA34) [Code_Near_Call]
;   <- 0xFFF0EAFD (sub_FFF0EA34) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF39AF5 (sub_FFF39AF5) [Code_Near_Call]
; ============================================================================

sub_FFF0EF8E:
  ; XREF IN: 0xFFF0EABA(Code_Near_Call), 0xFFF0EAFD(Code_Near_Call)
  FFF0EF8E  6080              sub     #8, sp
  FFF0EF90  FB32F88C0000      mov.l   #byte_8CF8, r3  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0EF96  F13F07            bclr    #7, 7[r3].b
  FFF0EF99  6615              mov.l   #1, r5
  FFF0EF9B  FB42018D0000      mov.l   #byte_8D01, r4  ; XREF OUT: 0x00008D01:byte_8D01
  FFF0EFA1  3C3400            mov.b   #0, 4[r3]
  FFF0EFA4  804D              mov.b   r5, 1[r4]
  FFF0EFA6  80C5              mov.b   r5, 2[r4]
  FFF0EFA8  F9490200FF        mov.w   #-100h, 4[r4]
  FFF0EFAD  A00A              mov.l   r2, 8+var_4[sp]
  FFF0EFAF  E301              mov.l   r1, 8+var_8[sp]
  FFF0EFB1  C301              mov.b   r1, 8+var_8[sp]
  FFF0EFB3  0542AB02          bsr.a   sub_FFF39AF5  ; XREF OUT: 0xFFF39AF5:sub_FFF39AF5
  FFF0EFB7  FB32F88C0000      mov.l   #byte_8CF8, r3  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0EFBD  80B9              mov.b   r1, 3[r3]
  FFF0EFBF  7FB8              clrpsw  i
loc_FFF0EFC1:
  ; XREF IN: 0xFFF0EFC6(Code_Near_Jump)
  FFF0EFC1  FD6A05            mvfc    psw, r5
  FFF0EFC4  7D05              btst    #10h, r5
  FFF0EFC6  21FB              bne.b   loc_FFF0EFC1  ; XREF OUT: 0xFFF0EFC1:loc_FFF0EFC1
  FFF0EFC8  FB4EA08108        mov.l   #byte_881A0, r4  ; XREF OUT: 0x000881A0:byte_881A0
  FFF0EFCD  B8CD              movu.w  6[r4], r5
  FFF0EFCF  7255000C          add     #0C00h, r5, r5
  FFF0EFD3  9145              mov.w   r5, 8[r4]
  FFF0EFD5  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0EFDA  F14897            bclr    #0, 97h[r4].b
  FFF0EFDD  F2471202          bset    #7, 212h[r4].b
  FFF0EFE1  FB42078D0000      mov.l   #byte_8D07, r4  ; XREF OUT: 0x00008D07:byte_8D07
  FFF0EFE7  FB520C040000      mov.l   #byte_40C, r5  ; XREF OUT: 0x0000040C:byte_40C
  FFF0EFED  C004              mov.b   8+var_8[sp], [r4]
  FFF0EFEF  E10501            mov.l   8+var_4[sp], [r5]
  FFF0EFF2  7FA8              setpsw  i
  FFF0EFF4  6702              rtsd    #2
