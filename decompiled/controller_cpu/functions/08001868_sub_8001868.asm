; ============================================================================
; Function: sub_8001868
; Address:  0x08001868 - 0x0800187C (size=20 bytes, chunks=1)
; Callees (2):
;   -> 0x0800180C (sub_800180C) [Code_Near_Call]
;   -> 0x0800180C (sub_800180C) [Code_Near_Jump]
; ============================================================================

sub_8001868:
  08001868  80B5              PUSH    {R7,LR}
  0800186A  0849              LDR     R1, =0x8003FFF  ; XREF OUT: 0x0800188C:dword_800188C
  0800186C  0848              LDR     R0, =0x8001000  ; XREF OUT: 0x08001890:dword_8001890
  0800186E  FFF7CDFF          BL      sub_800180C  ; XREF OUT: 0x0800180C:sub_800180C
  08001872  0449              LDR     R1, =0x80BF7FF  ; XREF OUT: 0x08001884:dword_8001884
  08001874  0448              LDR     R0, =App_VectorTable  ; XREF OUT: 0x08001888:off_8001888, 0x08004000:App_VectorTable
  08001876  BDE80440          POP.W   {R2,LR}
  0800187A  C7E7              B       sub_800180C  ; XREF OUT: 0x0800180C:sub_800180C
