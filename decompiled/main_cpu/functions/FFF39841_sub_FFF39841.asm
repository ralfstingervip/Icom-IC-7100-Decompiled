; ============================================================================
; Function: sub_FFF39841
; Address:  0xFFF39841 - 0xFFF39871 (size=48 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF18808 (sub_FFF1876A) [Code_Near_Call]
;   <- 0xFFF18827 (sub_FFF1876A) [Code_Near_Call]
;   <- 0xFFF1884A (sub_FFF1876A) [Code_Near_Call]
;   <- 0xFFF18899 (sub_FFF18866) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF03190 (sub_FFF03190) [Code_Near_Call]
;   -> 0xFFF031A2 (sub_FFF031A2) [Code_Near_Call]
;   -> 0xFFF1A4C1 (sub_FFF1A4C1) [Code_Near_Call]
; ============================================================================

sub_FFF39841:
  ; XREF IN: 0xFFF18808(Code_Near_Call), 0xFFF18827(Code_Near_Call), 0xFFF1884A(Code_Near_Call), 0xFFF18899(Code_Near_Jump)
  FFF39841  FB421AD90000      mov.l   #byte_D91A, r4  ; XREF OUT: 0x0000D91A:byte_D91A
  FFF39847  F84400            mov.b   #0, [r4]
  FFF3984A  054699FC          bsr.a   sub_FFF03190  ; XREF OUT: 0xFFF03190:sub_FFF03190
  FFF3984E  6121              cmp     #2, r1
  FFF39850  2120              bne.b   loc_FFF39870  ; XREF OUT: 0xFFF39870:loc_FFF39870
  FFF39852  7FB8              clrpsw  i
loc_FFF39854:
  ; XREF IN: 0xFFF39859(Code_Near_Jump)
  FFF39854  FD6A05            mvfc    psw, r5
  FFF39857  7D05              btst    #10h, r5
  FFF39859  21FB              bne.b   loc_FFF39854  ; XREF OUT: 0xFFF39854:loc_FFF39854
  FFF3985B  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF39860  F2581002          bclr    #0, 210h[r5].b
  FFF39864  053E99FC          bsr.a   sub_FFF031A2  ; XREF OUT: 0xFFF031A2:sub_FFF031A2
  FFF39868  6601              mov.l   #0, r1
  FFF3986A  05570CFE          bsr.a   sub_FFF1A4C1  ; XREF OUT: 0xFFF1A4C1:sub_FFF1A4C1
  FFF3986E  7FA8              setpsw  i
loc_FFF39870:
  ; XREF IN: 0xFFF39850(Code_Near_Jump)
  FFF39870  02                rts
