; ============================================================================
; Function: boot_isr_tramp_145
; Address:  0xFFF01790 - 0xFFF017D0 (size=64 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF00244 (non-func) [Code_Near_Jump]
;   <- 0xFFFFFDC4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_145:
  ; XREF IN: 0xFFF00244(Code_Near_Jump), 0xFFFFFDC4(Code_Near_Jump)
  FFF01790  6EEF              pushm   r14-r15
  FFF01792  7EC3              pushc   fpsw
  FFF01794  FD1F0F            mvfachi #0, A0, r15
  FFF01797  7EAF              push.l  r15
  FFF01799  FD1F2F            mvfacmi #0, A0, r15
  FFF0179C  6D0F              shll    #10h, r15
  FFF0179E  7EAF              push.l  r15
  FFF017A0  6E1D              pushm   r1-r13
  FFF017A2  EF01              mov.l   sp, r1
  FFF017A4  FB02B8370100      mov.l   #byte_137B8, sp  ; XREF OUT: 0x000137B8:byte_137B8
  FFF017AA  7EA1              push.l  r1
  FFF017AC  FBE21608F0FF      mov.l   #sub_FFF00816, r14  ; XREF OUT: 0xFFF00816:sub_FFF00816
  FFF017B2  7F1E              jsr     r14
  FFF017B4  7FA8              setpsw  i
  FFF017B6  FBE2555DF3FF      mov.l   #sub_FFF35D55, r14  ; XREF OUT: 0xFFF35D55:sub_FFF35D55
  FFF017BC  7F1E              jsr     r14
  FFF017BE  7EB0              pop     sp
  FFF017C0  6F1E              popm    r1-r14
  FFF017C2  FD171E            mvtaclo r14, A0
  FFF017C5  7EBE              pop     r14
  FFF017C7  FD170E            mvtachi r14, A0
  FFF017CA  7EE3              popc    fpsw
  FFF017CC  6FEF              popm    r14-r15
  FFF017CE  7F95              rte
