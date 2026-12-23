; ============================================================================
; Function: sub_8031886
; Address:  0x08031886 - 0x08031A44 (size=446 bytes, chunks=1)
; Callers (1):
;   <- 0x080643DE (sub_80643B8) [Code_Near_Call]
; Callees (26):
;   -> 0x08001C32 (sub_8001C32) [Code_Near_Call]
;   -> 0x08001CCA (sub_8001CCA) [Code_Near_Call]
;   -> 0x08001CDC (sub_8001CDC) [Code_Near_Call]
;   -> 0x08001CEE (sub_8001CEE) [Code_Near_Call]
;   -> 0x08033670 (sub_8033670) [Code_Near_Call]
;   -> 0x08033740 (sub_8033740) [Code_Near_Call]
;   -> 0x08033776 (sub_8033776) [Code_Near_Call]
;   -> 0x080337C8 (sub_80337C8) [Code_Near_Call]
;   -> 0x0803389C (sub_803389C) [Code_Near_Call]
;   -> 0x0803387A (sub_803387A) [Code_Near_Call]
;   -> 0x0803388A (sub_803388A) [Code_Near_Call]
;   -> 0x08033808 (sub_8033808) [Code_Near_Call]
;   -> 0x08033924 (sub_8033924) [Code_Near_Call]
;   -> 0x0803382E (sub_803382E) [Code_Near_Call]
;   -> 0x0803060C (sub_803060C) [Code_Near_Call]
;   -> 0x08033840 (sub_8033840) [Code_Near_Call]
;   -> 0x0803384A (sub_803384A) [Code_Near_Call]
;   -> 0x08033852 (sub_8033852) [Code_Near_Call]
;   -> 0x0803385C (sub_803385C) [Code_Near_Call]
;   -> 0x0803381A (sub_803381A) [Code_Near_Call]
;   -> 0x08033868 (sub_8033868) [Code_Near_Call]
;   -> 0x08001E90 (sub_8001E90) [Code_Near_Call]
;   -> 0x080022AE (sub_80022AE) [Code_Near_Call]
;   -> 0x0800203C (sub_800203C) [Code_Near_Call]
;   -> 0x080022D4 (sub_80022D4) [Code_Near_Call]
;   -> 0x080022C0 (sub_80022C0) [Code_Near_Call]
; ============================================================================

sub_8031886:
  ; XREF IN: 0x080643DE(Code_Near_Call)
  08031886  30B5              PUSH    {R4,R5,LR}
  08031888  95B0              SUB     SP, SP, #0x54
  0803188A  0020              MOVS    R0, #0
  0803188C  D0F7D1F9          BL      sub_8001C32  ; XREF OUT: 0x08001C32:sub_8001C32
  08031890  0121              MOVS    R1, #1
  08031892  0120              MOVS    R0, #1
  08031894  D0F719FA          BL      sub_8001CCA  ; XREF OUT: 0x08001CCA:sub_8001CCA
  08031898  0121              MOVS    R1, #1
  0803189A  4FF40070          MOV.W   R0, #0x200
  0803189E  D0F71DFA          BL      sub_8001CDC  ; XREF OUT: 0x08001CDC:sub_8001CDC
  080318A2  0121              MOVS    R1, #1
  080318A4  0820              MOVS    R0, #8
  080318A6  D0F722FA          BL      sub_8001CEE  ; XREF OUT: 0x08001CEE:sub_8001CEE
  080318AA  854C              LDR     R4, =unk_40020008  ; XREF OUT: 0x08031AC0:off_8031AC0, 0x40020008:unk_40020008
  080318AC  2046              MOV     R0, R4
  080318AE  01F0DFFE          BL      sub_8033670  ; XREF OUT: 0x08033670:sub_8033670
  080318B2  8448              LDR     R0, =unk_4001244C  ; XREF OUT: 0x08031AC4:off_8031AC4, 0x4001244C:unk_4001244C
  080318B4  0990              STR     R0, [SP,#0x60+var_3C]
  080318B6  804D              LDR     R5, =byte_20001E04  ; XREF OUT: 0x08031AB8:off_8031AB8, 0x20001E04:byte_20001E04
  080318B8  05F11000          ADD.W   R0, R5, #0x10
  080318BC  0A90              STR     R0, [SP,#0x60+var_38]
  080318BE  0020              MOVS    R0, #0
  080318C0  0B90              STR     R0, [SP,#0x60+var_34]
  080318C2  0720              MOVS    R0, #7
  080318C4  0C90              STR     R0, [SP,#0x60+var_30]
  080318C6  0020              MOVS    R0, #0
  080318C8  0D90              STR     R0, [SP,#0x60+var_2C]
  080318CA  8020              MOVS    R0, #0x80
  080318CC  0E90              STR     R0, [SP,#0x60+var_28]
  080318CE  4FF48070          MOV.W   R0, #0x100
  080318D2  0F90              STR     R0, [SP,#0x60+var_24]
  080318D4  4FF48060          MOV.W   R0, #0x400
  080318D8  1090              STR     R0, [SP,#0x60+var_20]
  080318DA  2020              MOVS    R0, #0x20 ; ' '
  080318DC  1190              STR     R0, [SP,#0x60+var_1C]
  080318DE  4FF40050          MOV.W   R0, #0x2000
  080318E2  1290              STR     R0, [SP,#0x60+var_18]
  080318E4  0020              MOVS    R0, #0
  080318E6  1390              STR     R0, [SP,#0x60+var_14]
  080318E8  09A9              ADD     R1, SP, #0x60+var_3C
  080318EA  2046              MOV     R0, R4
  080318EC  01F028FF          BL      sub_8033740  ; XREF OUT: 0x08033740:sub_8033740
  080318F0  0121              MOVS    R1, #1
  080318F2  2046              MOV     R0, R4
  080318F4  01F03FFF          BL      sub_8033776  ; XREF OUT: 0x08033776:sub_8033776
  080318F8  0020              MOVS    R0, #0
  080318FA  0490              STR     R0, [SP,#0x60+var_50]
  080318FC  0120              MOVS    R0, #1
  080318FE  8DF81400          STRB.W  R0, [SP,#0x60+var_4C]
  08031902  0020              MOVS    R0, #0
  08031904  8DF81500          STRB.W  R0, [SP,#0x60+var_4B]
  08031908  4FF46020          MOV.W   R0, #0xE0000
  0803190C  0690              STR     R0, [SP,#0x60+var_48]
  0803190E  0020              MOVS    R0, #0
  08031910  0790              STR     R0, [SP,#0x60+var_44]
  08031912  0720              MOVS    R0, #7
  08031914  8DF82000          STRB.W  R0, [SP,#0x60+var_40]
  08031918  6B4C              LDR     R4, =ADC1_SR  ; XREF OUT: 0x08031AC8:off_8031AC8, 0x40012400:ADC1_SR
  0803191A  04A9              ADD     R1, SP, #0x60+var_50
  0803191C  2046              MOV     R0, R4
  0803191E  01F053FF          BL      sub_80337C8  ; XREF OUT: 0x080337C8:sub_80337C8
  08031922  0623              MOVS    R3, #6
  08031924  0122              MOVS    R2, #1
  08031926  0021              MOVS    R1, #0
  08031928  2046              MOV     R0, R4
  0803192A  01F0B7FF          BL      sub_803389C  ; XREF OUT: 0x0803389C:sub_803389C
  0803192E  0623              MOVS    R3, #6
  08031930  0222              MOVS    R2, #2
  08031932  0121              MOVS    R1, #1
  08031934  2046              MOV     R0, R4
  08031936  01F0B1FF          BL      sub_803389C  ; XREF OUT: 0x0803389C:sub_803389C
  0803193A  0623              MOVS    R3, #6
  0803193C  0322              MOVS    R2, #3
  0803193E  0221              MOVS    R1, #2
  08031940  2046              MOV     R0, R4
  08031942  01F0ABFF          BL      sub_803389C  ; XREF OUT: 0x0803389C:sub_803389C
  08031946  0623              MOVS    R3, #6
  08031948  0422              MOVS    R2, #4
  0803194A  0321              MOVS    R1, #3
  0803194C  2046              MOV     R0, R4
  0803194E  01F0A5FF          BL      sub_803389C  ; XREF OUT: 0x0803389C:sub_803389C
  08031952  0623              MOVS    R3, #6
  08031954  0522              MOVS    R2, #5
  08031956  0721              MOVS    R1, #7
  08031958  2046              MOV     R0, R4
  0803195A  01F09FFF          BL      sub_803389C  ; XREF OUT: 0x0803389C:sub_803389C
  0803195E  0623              MOVS    R3, #6
  08031960  1A46              MOV     R2, R3
  08031962  0821              MOVS    R1, #8
  08031964  2046              MOV     R0, R4
  08031966  01F099FF          BL      sub_803389C  ; XREF OUT: 0x0803389C:sub_803389C
  0803196A  0623              MOVS    R3, #6
  0803196C  0722              MOVS    R2, #7
  0803196E  0921              MOVS    R1, #9
  08031970  2046              MOV     R0, R4
  08031972  01F093FF          BL      sub_803389C  ; XREF OUT: 0x0803389C:sub_803389C
  08031976  0721              MOVS    R1, #7
  08031978  2046              MOV     R0, R4
  0803197A  01F07EFF          BL      sub_803387A  ; XREF OUT: 0x0803387A:sub_803387A
  0803197E  0121              MOVS    R1, #1
  08031980  2046              MOV     R0, R4
  08031982  01F082FF          BL      sub_803388A  ; XREF OUT: 0x0803388A:sub_803388A
  08031986  0121              MOVS    R1, #1
  08031988  2046              MOV     R0, R4
  0803198A  01F03DFF          BL      sub_8033808  ; XREF OUT: 0x08033808:sub_8033808
  0803198E  1220              MOVS    R0, #0x12
  08031990  8DF80000          STRB.W  R0, [SP,#0x60+var_60]
  08031994  0120              MOVS    R0, #1
  08031996  8DF80100          STRB.W  R0, [SP,#0x60+var_5F]
  0803199A  8DF80200          STRB.W  R0, [SP,#0x60+var_5E]
  0803199E  8DF80300          STRB.W  R0, [SP,#0x60+var_5D]
  080319A2  00A8              ADD     R0, SP, #0x60+var_60
  080319A4  01F0BEFF          BL      sub_8033924  ; XREF OUT: 0x08033924:sub_8033924
  080319A8  0122              MOVS    R2, #1
  080319AA  4FF40871          MOV.W   R1, #0x220
  080319AE  2046              MOV     R0, R4
  080319B0  01F03DFF          BL      sub_803382E  ; XREF OUT: 0x0803382E:sub_803382E
  080319B4  0122              MOVS    R2, #1
  080319B6  0721              MOVS    R1, #7
  080319B8  2846              MOV     R0, R5
  080319BA  FEF727FE          BL      sub_803060C  ; XREF OUT: 0x0803060C:sub_803060C
  080319BE  2046              MOV     R0, R4
  080319C0  01F03EFF          BL      sub_8033840  ; XREF OUT: 0x08033840:sub_8033840
loc_80319C4:
  ; XREF IN: 0x080319CC(Code_Near_Jump)
  080319C4  2046              MOV     R0, R4
  080319C6  01F040FF          BL      sub_803384A  ; XREF OUT: 0x0803384A:sub_803384A
  080319CA  0028              CMP     R0, #0
  080319CC  FAD1              BNE     loc_80319C4  ; XREF OUT: 0x080319C4:loc_80319C4
  080319CE  2046              MOV     R0, R4
  080319D0  01F03FFF          BL      sub_8033852  ; XREF OUT: 0x08033852:sub_8033852
loc_80319D4:
  ; XREF IN: 0x080319DC(Code_Near_Jump)
  080319D4  2046              MOV     R0, R4
  080319D6  01F041FF          BL      sub_803385C  ; XREF OUT: 0x0803385C:sub_803385C
  080319DA  0028              CMP     R0, #0
  080319DC  FAD1              BNE     loc_80319D4  ; XREF OUT: 0x080319D4:loc_80319D4
  080319DE  0121              MOVS    R1, #1
  080319E0  2046              MOV     R0, R4
  080319E2  01F01AFF          BL      sub_803381A  ; XREF OUT: 0x0803381A:sub_803381A
  080319E6  0020              MOVS    R0, #0
  080319E8  A872              STRB    R0, [R5,#(byte_20001E0E - 0x20001E04)]  ; XREF OUT: 0x20001E0E:byte_20001E0E
  080319EA  0121              MOVS    R1, #1
  080319EC  2046              MOV     R0, R4
  080319EE  01F03BFF          BL      sub_8033868  ; XREF OUT: 0x08033868:sub_8033868
  080319F2  364C              LDR     R4, =TIM5_CR1  ; XREF OUT: 0x08031ACC:off_8031ACC, 0x40000C00:TIM5_CR1
  080319F4  2046              MOV     R0, R4
  080319F6  D0F74BFA          BL      sub_8001E90  ; XREF OUT: 0x08001E90:sub_8001E90
  080319FA  01A8              ADD     R0, SP, #0x60+var_5C
  080319FC  D0F757FC          BL      sub_80022AE  ; XREF OUT: 0x080022AE:sub_80022AE
  08031A00  9920              MOVS    R0, #0x99
  08031A02  ADF80800          STRH.W  R0, [SP,#0x60+var_58]
  08031A06  1F20              MOVS    R0, #0x1F
  08031A08  ADF80400          STRH.W  R0, [SP,#0x60+var_5C]
  08031A0C  01A9              ADD     R1, SP, #0x60+var_5C
  08031A0E  2046              MOV     R0, R4
  08031A10  D0F714FB          BL      sub_800203C  ; XREF OUT: 0x0800203C:sub_800203C
  08031A14  3220              MOVS    R0, #0x32 ; '2'
  08031A16  8DF80000          STRB.W  R0, [SP,#0x60+var_60]
  08031A1A  0120              MOVS    R0, #1
  08031A1C  8DF80100          STRB.W  R0, [SP,#0x60+var_5F]
  08031A20  8DF80200          STRB.W  R0, [SP,#0x60+var_5E]
  08031A24  8DF80300          STRB.W  R0, [SP,#0x60+var_5D]
  08031A28  00A8              ADD     R0, SP, #0x60+var_60
  08031A2A  01F07BFF          BL      sub_8033924  ; XREF OUT: 0x08033924:sub_8033924
  08031A2E  0122              MOVS    R2, #1
  08031A30  0121              MOVS    R1, #1
  08031A32  2046              MOV     R0, R4
  08031A34  D0F74EFC          BL      sub_80022D4  ; XREF OUT: 0x080022D4:sub_80022D4
  08031A38  0121              MOVS    R1, #1
  08031A3A  2046              MOV     R0, R4
  08031A3C  D0F740FC          BL      sub_80022C0  ; XREF OUT: 0x080022C0:sub_80022C0
  08031A40  15B0              ADD     SP, SP, #0x54 ; 'T'
  08031A42  30BD              POP     {R4,R5,PC}
